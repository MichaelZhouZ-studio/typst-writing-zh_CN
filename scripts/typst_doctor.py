#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Typst 环境体检：只读探测编译器、真实字体族与字重、模板族名可用性。

用途：在编译前回答三个问题——
  1. 本机有没有可用的 typst / tinymist 编译器？
  2. 本机实际装了哪些（思源/方正）字体族，各自有哪些真实字重？
  3. 模板候选列表里写的族名，哪些在本机真实存在、哪些会回退？

用法:
    python typst_doctor.py                       # 体检默认 7 套顶层 + 7 套 classic 模板
    python typst_doctor.py --templates a.typ b.typ
    python typst_doctor.py --no-templates        # 只查环境，不查模板族名

说明：本脚本只读，不写任何文件、不安装字体、不联网。
      字体查询依赖 Python 包 typst（与 Typst 引擎同一套字体簿）；未安装时给出安装提示并退出 0。
退出码: 0 体检完成；2 参数错误。
"""

from __future__ import annotations

import argparse
import shutil
import subprocess
import sys
from pathlib import Path

for _stream in (sys.stdout, sys.stderr):
    if hasattr(_stream, "reconfigure"):
        try:
            _stream.reconfigure(encoding="utf-8")
        except Exception:  # noqa: BLE001
            pass

# 常见 tinymist 安装位置（VSCode 扩展）
TINYMIST_HINTS = [
    Path.home() / ".vscode" / "extensions",
]

import re as _re
# 只取 font: 参数后紧跟的括号/数组内的引号字符串，避免把正文、主题名、标题文字误判为族名。
FONT_ARG = _re.compile(r"font\s*:\s*(\([^;\n]*?\)|\[[^\]\n]*\])", _re.S)
# 字族候选变量：#let S-SANS = ("Source Han Sans", ...) / #let F-BODY = (...)
FONT_LET = _re.compile(r"#let\s+(?:S-|F-)[A-Z0-9-]*\s*=\s*(\([^\n]*\))")
QUOTED = _re.compile(r'"([^"\n]+)"')
FONTISH = _re.compile(
    r"^(Source Han|思源|FZ|方正|SimSun|SimHei|KaiTi|FangSong|Noto|LXGW|"
    r"ST[A-Z]|Arial|Times New Roman|DejaVu Sans Mono|Consolas|"
    r"LXGW|Droid|Libertinus|MingLiU|PMingLiU|NSimSun)",
)


def find_compilers() -> list[tuple[str, str]]:
    """返回 (名称, 版本/路径) 列表。"""
    found: list[tuple[str, str]] = []
    for cmd in ("typst", "tinymist"):
        p = shutil.which(cmd)
        if p:
            try:
                v = subprocess.run([p, "--version"], capture_output=True, text=True, timeout=10)
                ver = (v.stdout or v.stderr).strip().splitlines()[0]
            except Exception:  # noqa: BLE001
                ver = p
            found.append((cmd, ver))
    # 扫描 VSCode 扩展里的 tinymist.exe
    for root in TINYMIST_HINTS:
        if not root.exists():
            continue
        for exe in root.glob("myriad-dreamin.tinymist-*/out/tinymist.exe"):
            try:
                v = subprocess.run([str(exe), "--version"], capture_output=True, text=True, timeout=10)
                ver = (v.stdout or v.stderr).strip().splitlines()[0]
            except Exception:  # noqa: BLE001
                ver = str(exe)
            found.append(("tinymist(vscode-ext)", f"{ver} @ {exe}"))
    return found


def load_fonts():
    """返回 (families: dict[str, set[str]], Fonts 对象) 或 (None, None)。"""
    try:
        import typst  # type: ignore
    except ImportError:
        return None, None
    fonts = typst.Fonts()
    fam: dict[str, set[str]] = {}
    for f in fonts.fonts():
        name = f.family
        name = name if isinstance(name, str) else ",".join(name)
        fam.setdefault(name, set()).add(str(f.weight))
    return fam, fonts


def show_relevant_fonts(fam: dict[str, set[str]]) -> None:
    print("\n=== 本机相关字体族与真实字重（来源：typst.Fonts）===")
    groups = {
        "思源/Source Han": lambda n: "source han" in n.lower() or "思源" in n,
        "魏碑/楷/隶书类": lambda n: any(k in n.lower() for k in
                                     ("weibei", "xinwei", "lisu", "kai", "楷", "隶", "魏", "fangsong", "仿宋")),
    }
    for label, pred in groups.items():
        print(f"\n-- {label} --")
        hits = [(n, sorted(w)) for n, w in fam.items() if pred(n)]
        if not hits:
            print("   （无）")
        for n, ws in sorted(hits):
            print(f"   {n}: {', '.join(ws)}")


def check_templates(paths: list[Path], fam: dict[str, set[str]]) -> None:
    print("\n=== 模板候选族名可用性 ===")
    total_missing = 0
    for p in paths:
        if not p.exists():
            print(f"{p}: 文件不存在"); continue
        text = p.read_text(encoding="utf-8")
        # 收集 #let XXX = (...) 中的字族候选变量 + font: 参数里的引号名
        candidates: set[str] = set()
        for m in FONT_ARG.finditer(text):
            candidates.update(QUOTED.findall(m.group(1)))
        for m in FONT_LET.finditer(text):
            candidates.update(QUOTED.findall(m.group(1)))
        # 只看像字体名的字符串；覆盖 covers 映射的 name: 也在此列
        candidates = {q for q in candidates if FONTISH.match(q)}
        quoted = sorted(candidates)
        missing = [q for q in quoted if q not in fam]
        total_missing += len(missing)
        status = "OK" if not missing else "MISSING"
        print(f"[{status}] {p}")
        for q in missing:
            print(f"      本机不存在族名: {q!r}")
    if total_missing:
        print(f"\n提示：{total_missing} 个族名本机不存在。 Typst 会按候选列表回退；"
              "若候选末尾也不是真实中文字体，可能回退到系统书法字体（如 LiSu 隶书）。")
    else:
        print("\n所有模板族名在本机均真实存在。")


def main() -> int:
    ap = argparse.ArgumentParser(description="Typst 环境体检（只读）")
    ap.add_argument("--templates", nargs="*", help="要检查族名的 .typ 文件")
    ap.add_argument("--no-templates", action="store_true", help="只查环境，不查模板族名")
    args = ap.parse_args()

    print("=== Typst 编译器 ===")
    comps = find_compilers()
    if comps:
        for name, ver in comps:
            print(f"   {name}: {ver}")
        print("   => 可运行 compile 子命令做真实编译验证。")
    else:
        print("   未找到 typst / tinymist 编译器；只能用 typst_lint.py 做静态检查。")

    fam, _ = load_fonts()
    if fam is None:
        print("\n提示：未安装 Python 包 typst，跳过字体查询与模板族名检查（pip install typst）。")
        return 0
    show_relevant_fonts(fam)

    if not args.no_templates:
        paths = args.templates
        if paths is None:
            root = Path(__file__).resolve().parent.parent / "assets" / "templates"
            paths = sorted(root.glob("*.typ")) + sorted((root / "classic").glob("*.typ"))
        check_templates([Path(x) for x in paths], fam)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
