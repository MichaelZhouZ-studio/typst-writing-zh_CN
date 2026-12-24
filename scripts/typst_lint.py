#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Typst 中文排版预检：在编译之前抓出最常见的问题。

用法:
    python typst_lint.py doc.typ
    python typst_lint.py chapters/*.typ --strict
    python typst_lint.py doc.typ --no-fonts

检查项:
    - 中文字体是否真实安装（需要 Python 包 typst；
      顶层思源模板带 FONTSET="source" 只校验思源族名，classic/ 自用模板带
      FONTSET="founder" 只校验方正族名；无标记的旧文件按原逻辑校验）
    - 中文文档是否设置 lang/region
    - 是否写全 #set document(title, author, description, keywords)（缺一项对应 PDF 属性栏就是空的；占位 author 给 INFO）
    - 反斜杠路径（Typst 0.15 起禁止）
    - @preview 包是否漏写版本
    - LaTeX / Markdown 语法残留
    - 中文句子里的半角标点
    - 手写“图 1”“表 2”“式 (3)”编号
    - 中文与 @引用 之间多写空格（应写“如@fig:x 所示”）
    - 源码换行导致的汉字间空格
    - 未定义的交叉引用、TODO 占位

退出码:
    0  通过
    1  有 ERROR（--strict 时 WARN 也算）
    2  文件/参数错误
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

for _stream in (sys.stdout, sys.stderr):
    if hasattr(_stream, "reconfigure"):
        try:
            _stream.reconfigure(encoding="utf-8")
        except Exception:  # noqa: BLE001
            pass

CJK = re.compile(r"[\u4e00-\u9fff]")
CJK_END = re.compile(r"[\u4e00-\u9fff]$")
CJK_START = re.compile(r"^[\u4e00-\u9fff]")
FENCE = re.compile(r"^\s*```")
PREVIEW = re.compile(r"@preview/([A-Za-z0-9_-]+)(?!\s*:)")
PREVIEW_ANY = re.compile(r"@preview/([A-Za-z0-9_-]+)")
BACKSLASH_PATH = re.compile(r'"[^"\n]*\\[^"\n]*"')
LATEX = re.compile(
    r"\\(section|subsection|subsubsection|paragraph|textbf|textit|emph|"
    r"begin|end|cite|ref|label|frac|sqrt|sum|int|alpha|beta|gamma|"
    r"item|hline|centering|caption)\b"
)
MD_BOLD = re.compile(r"\*\*[^*\n]+\*\*")
HALF_PUNCT = re.compile(r"([\u4e00-\u9fff])[ \t]*[,;:?!][ \t]*([\u4e00-\u9fff])")
MANUAL_NUM = re.compile(r"(如图|见表|参见|式)\s*[（(]?\s*\d+\s*[）)]?")
ELLIPSIS = re.compile(r"[\u4e00-\u9fff]\.\.\.[\u4e00-\u9fff]")
DASH = re.compile(r"[\u4e00-\u9fff]--+[\u4e00-\u9fff]")
SPACE_BEFORE_REF = re.compile(r"[\u4e00-\u9fff][ \t]+@[A-Za-z]")
LABEL = re.compile(r"<([A-Za-z][\w:.-]*)>")
REF = re.compile(r"@([A-Za-z][\w:.-]*)")
FONT_BLOCK = re.compile(r"font\s*:\s*")
FONTSET_DECL = re.compile(r'#let\s+FONTSET\s*=\s*"(source|founder)"')
QUOTED = re.compile(r'"([^"\n]+)"')
FOUNDER_FONT = re.compile(r"^(FZ[A-Za-z0-9_-]*|方正[\u4e00-\u9fffa-zA-Z0-9（）_]+)$")
SOURCE_FONT = re.compile(r"Source Han|思源", re.IGNORECASE)
# 系统字体与 Noto 不参与双分支判定：Noto 与思源同源但族名不同，不能当作思源通过
SYSTEM_FONT = re.compile(
    r"SimSun|SimHei|KaiTi|FangSong|Times New Roman|Arial|Microsoft YaHei|Noto",
    re.IGNORECASE,
)
SOURCE_SUFFIX = re.compile(r"\s*(SC|CN)$", re.IGNORECASE)


class Report:
    def __init__(self, path: Path) -> None:
        self.path = path
        self.items: list[tuple[str, int, str]] = []
        self.errors = 0
        self.warnings = 0
        self.infos = 0

    def add(self, severity: str, line: int, message: str) -> None:
        self.items.append((severity, line, message))
        if severity == "ERROR":
            self.errors += 1
        elif severity == "WARN":
            self.warnings += 1
        else:
            self.infos += 1

    def dump(self) -> None:
        if not self.items:
            print(f"{self.path}: OK")
            return
        for severity, line, message in sorted(self.items, key=lambda x: (x[1], x[0])):
            print(f"{self.path}:{line}: {severity}: {message}")
        print(
            f"{self.path}: {self.errors} error, "
            f"{self.warnings} warning, {self.infos} info"
        )


def line_of(text: str, index: int) -> int:
    return text.count("\n", 0, index) + 1


def extract_fonts(text: str) -> list[tuple[str, int]]:
    """提取 font: (...) 里的字体族名，跳过 covers: 的值。"""
    found: list[tuple[str, int]] = []
    for match in FONT_BLOCK.finditer(text):
        j = match.end()
        while j < len(text) and text[j] in " \t\r\n":
            j += 1
        if j >= len(text) or text[j] != "(":
            # 也可能是 font: "单个字体"
            single = re.match(r'"([^"\n]+)"', text[j:])
            if single:
                found.append((single.group(1), line_of(text, j)))
            continue

        start = j + 1
        depth = 1
        i = start
        in_string = False
        while i < len(text) and depth > 0:
            ch = text[i]
            if ch == '"' and (i == 0 or text[i - 1] != "\\"):
                in_string = not in_string
            elif not in_string:
                if ch == "(":
                    depth += 1
                elif ch == ")":
                    depth -= 1
            i += 1
        block = text[start:i]
        for q in re.finditer(r'"([^"\n]+)"', block):
            prefix = block[max(0, q.start() - 20): q.start()]
            if "covers" in prefix:
                continue
            found.append((q.group(1), line_of(text, start + q.start())))
    return found


def installed_fonts() -> set[str] | None:
    try:
        import typst  # type: ignore
    except ImportError:
        return None
    try:
        return {f.family.lower() for f in typst.Fonts().fonts()}
    except Exception:  # noqa: BLE001
        return None


def _source_base(name: str) -> str:
    """思源族名归一化：去掉区域子集后缀 SC / CN（不同发行包写法不同，任一已装即可）。"""
    return SOURCE_SUFFIX.sub("", name.strip())


def lint_text(path: Path, text: str, fonts: set[str] | None) -> Report:
    report = Report(path)
    lines = text.splitlines()
    labelled = {m.group(1) for m in LABEL.finditer(text)}
    refs: list[tuple[str, int]] = []

    in_fence = False
    for lineno, line in enumerate(lines, 1):
        stripped = line.strip()

        if FENCE.match(line):
            in_fence = not in_fence
            continue

        # TODO 在任何地方都提示
        if re.search(r"\b(TODO|FIXME|XXX)\b", line):
            report.add("INFO", lineno, "存在 TODO/FIXME 占位，交付前处理")

        if in_fence:
            continue

        # 注释行跳过大部分规则
        if stripped.startswith("//"):
            continue

        if BACKSLASH_PATH.search(line):
            report.add("ERROR", lineno, "路径使用了反斜杠；Typst 0.15 起请用 /")

        for m in PREVIEW_ANY.finditer(line):
            tail = line[m.end():]
            if not re.match(r"\s*:\s*\d", tail):
                report.add(
                    "ERROR",
                    lineno,
                    f"包 @preview/{m.group(1)} 缺少版本号，应写成 "
                    f"@preview/{m.group(1)}:x.y.z",
                )

        if LATEX.search(line):
            report.add("WARN", lineno, "疑似 LaTeX 语法残留（\\section、\\cite 等）")

        if MD_BOLD.search(line):
            report.add("WARN", lineno, "疑似 Markdown 粗体 **...**，Typst 用 *...*")

        for m in HALF_PUNCT.finditer(line):
            report.add(
                "WARN",
                lineno,
                f"中文句子中出现半角标点 {m.group(0)!r}，应改全角",
            )
            break

        if MANUAL_NUM.search(line):
            report.add(
                "WARN",
                lineno,
                "疑似手写图表/公式编号；改用 @label 自动引用",
            )

        if ELLIPSIS.search(line):
            report.add("WARN", lineno, "中文省略号请用 ……（六点）")

        if DASH.search(line):
            report.add("WARN", lineno, "中文破折号请用 ——（两字宽）")

        if SPACE_BEFORE_REF.search(line):
            report.add(
                "WARN",
                lineno,
                "中文与 @引用 之间不要加空格；写成“如@fig:x 所示”"
                "（@ 前无空格，后面加空格或标点）",
            )

        for m in REF.finditer(line):
            key = m.group(1)
            if ":" in key:  # 只用带冒号的约定判断交叉引用，避免误伤文献键
                refs.append((key, lineno))

    if CJK.search(text):
        if not re.search(r'lang\s*:\s*"zh', text):
            report.add("WARN", 1, '中文文档未设置 lang: "zh"，断行和标点会按英文规则处理')
        if not re.search(r'region\s*:\s*"(CN|TW|HK)"', text):
            report.add("INFO", 1, '建议设置 region: "CN"（或 TW/HK）')

    # 文档属性：每份交付文档都应有 #set document(title, author, description, keywords)，
    # 否则 PDF 属性栏对应栏是空的
    doc = re.search(r"set\s+document\s*\(", text)
    if not doc:
        report.add(
            "WARN", 1,
            "缺少 #set document(title, author, description, keywords)，导出的 PDF 属性栏会是空的",
        )
    else:
        depth, end = 0, min(len(text), doc.end() + 2000)
        for i in range(doc.end() - 1, end):
            if text[i] == "(":
                depth += 1
            elif text[i] == ")":
                depth -= 1
                if depth == 0:
                    end = i
                    break
        body = text[doc.end():end]
        if not re.search(r"\bauthor\s*:", body):
            report.add("WARN", 1, "set document 缺少 author，导出的 PDF 作者栏会是空的")
        else:
            am = re.search(r'\bauthor\s*:\s*"([^"]*)"', body)
            if am and am.group(1).strip() in ("作者", "姓名", "佚名", "编辑部", "typst-writing", "Your Name"):
                report.add(
                    "INFO", 1,
                    f'set document 的 author 仍是占位 "{am.group(1)}"，交付前改成实际作者或偏好称呼',
                )
        if not re.search(r"\bdescription\s*:", body):
            report.add("WARN", 1, "set document 缺少 description，导出的 PDF 主题栏会是空的")
        if not re.search(r"\bkeywords\s*:", body):
            report.add("WARN", 1, "set document 缺少 keywords，导出的 PDF 关键字栏会是空的")

    for key, lineno in refs:
        if key not in labelled:
            report.add("ERROR", lineno, f"引用 @{key} 找不到对应标签 <{key}>")

    fontset = FONTSET_DECL.search(text)
    if fonts is not None:
        # 双版本并存：顶层思源模板带 FONTSET="source"，classic/ 自用模板带 "founder"。
        # 有标记时只校验该字族；无标记的旧文件同时校验 FZ 与 Source Han 族名。
        # 系统字体与 Noto 不参与判定；若没识别到任何字族名，退回原 font: 块检查。
        selected = fontset.group(1) if fontset else "founder"
        installed_bases = {_source_base(f) for f in fonts}
        seen: set[str] = set()
        for q in QUOTED.finditer(text):
            name = q.group(1)
            low = name.lower()
            if low in seen or SYSTEM_FONT.search(name):
                continue
            is_founder = bool(FOUNDER_FONT.match(name))
            is_source = bool(SOURCE_FONT.search(name))
            if fontset is not None:
                if selected == "founder" and not is_founder:
                    continue
                if selected == "source" and not is_source:
                    continue
            elif not (is_founder or is_source):
                continue
            seen.add(low)
            ok = low in fonts or (is_source and _source_base(name).lower() in installed_bases)
            if not ok:
                report.add(
                    "WARN",
                    line_of(text, q.start()),
                    f"字体未安装或名称不符（{selected} 版本）：{name}",
                )
        if not seen:
            for name, lineno in extract_fonts(text):
                low = name.lower()
                if low in seen:
                    continue
                seen.add(low)
                if low not in fonts:
                    report.add("WARN", lineno, f"字体未安装或名称不符：{name}")

    # 源码折行：上一行以汉字结尾，下一行以汉字开头（跳过代码块与缩进后的标记行）
    in_fence_lines: list[bool] = []
    fence_state = False
    for raw in lines:
        if FENCE.match(raw):
            fence_state = not fence_state
            in_fence_lines.append(True)
        else:
            in_fence_lines.append(fence_state)

    for i in range(len(lines) - 1):
        if in_fence_lines[i] or in_fence_lines[i + 1]:
            continue
        cur = lines[i].rstrip()
        nxt = lines[i + 1].lstrip()
        if not cur or not nxt:
            continue
        if cur.lstrip().startswith("//") or nxt.startswith("//"):
            continue
        if cur.lstrip().startswith(("=", "-", "+", "/", "#", ">", "|")):
            continue
        if CJK_END.search(cur) and CJK_START.search(nxt):
            report.add(
                "INFO",
                i + 2,
                "汉字之间的源码换行会变成空格；可改用单行段落或引入 cjk-unbreak",
            )

    return report


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Typst 中文排版预检",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog=__doc__,
    )
    parser.add_argument("files", nargs="+", help="要检查的 .typ 文件")
    parser.add_argument("--strict", action="store_true", help="把 WARN 也视为失败")
    parser.add_argument("--no-fonts", action="store_true", help="跳过字体安装检查")
    args = parser.parse_args(argv)

    fonts = None if args.no_fonts else installed_fonts()
    if not args.no_fonts and fonts is None:
        print("提示：未安装 Python 包 typst，跳过字体检查（pip install typst）")

    total_errors = 0
    total_warnings = 0
    for name in args.files:
        path = Path(name)
        if not path.exists():
            print(f"{path}: 文件不存在", file=sys.stderr)
            return 2
        try:
            text = path.read_text(encoding="utf-8")
        except UnicodeDecodeError:
            print(f"{path}: 不是 UTF-8 文件", file=sys.stderr)
            return 2
        report = lint_text(path, text, fonts)
        report.dump()
        total_errors += report.errors
        total_warnings += report.warnings

    if total_errors:
        return 1
    if args.strict and total_warnings:
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
