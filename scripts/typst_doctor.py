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


def _normalize_family(name: str) -> str:
    """把 Adobe CJK 的“每字重一族”命名归一到基础族名（与 Typst 归并行为一致）。

    'Source Han Serif SC Medium' -> 'Source Han Serif SC'；'Source Han Sans' 不变。
    """
    suffixes = (" ExtraLight", " Light", " SemiLight", " Normal", " Medium",
                " SemiBold", " Bold", " Heavy", " Black")
    for s in suffixes:
        if name.endswith(s):
            return name[: -len(s)]
    return name


def load_fonts():
    """返回 (families: dict[str, set[str]], sources: list[str])。

    合并两类来源：
      1. Python typst 的系统字体簿（不读 TYPST_FONT_PATHS）；
      2. TYPST_FONT_PATHS 指向的目录（用 fontTools 读 OTF/TTF，按字重归并族名）。
    """
    fam: dict[str, set[str]] = {}
    sources: list[str] = []
    try:
        import typst  # type: ignore
        for f in typst.Fonts().fonts():
            name = f.family
            name = name if isinstance(name, str) else ",".join(name)
            fam.setdefault(name, set()).add(str(f.weight))
        sources.append("typst.Fonts() 系统字体簿")
    except ImportError:
        pass
    # TYPST_FONT_PATHS 目录（tinymist/typst 编译时的额外字体路径）
    env_paths = __import__("os").environ.get("TYPST_FONT_PATHS", "")
    if env_paths:
        try:
            from fontTools.ttLib import TTFont  # type: ignore
            for seg in env_paths.split(__import__("os").pathsep):
                seg = seg.strip()
                if not seg or not Path(seg).exists():
                    continue
                for p in Path(seg).rglob("*"):
                    if p.suffix.lower() not in (".otf", ".ttf", ".ttc"):
                        continue
                    try:
                        ft = TTFont(str(p), fontNumber=0, lazy=True)
                        name = ft["name"].getDebugName(1)
                        weight = ft["OS/2"].usWeightClass if "OS/2" in ft else 400
                        if name:
                            fam.setdefault(_normalize_family(name), set()).add(str(weight))
                    except Exception:  # noqa: BLE001
                        continue
            sources.append(f"TYPST_FONT_PATHS={env_paths}")
        except ImportError:
            pass
    return fam, sources


def check_serif_weights(fam: dict[str, set[str]]) -> None:
    """思源宋体需 Regular/Medium/Bold 三档；仅 Heavy 会让正文发黑，给出 WARN 与安装引导。"""
    print("\n=== 思源宋体字重完备性 ===")
    serif = next((n for n in fam if n.lower() == "source han serif sc"), None)
    weights = fam.get(serif, set()) if serif else set()
    need = {"400": "Regular", "500": "Medium", "700": "Bold"}
    missing = [label for w, label in need.items() if w not in weights]
    if not serif:
        print("  [WARN] 未检测到 Source Han Serif SC 族。")
    elif missing:
        print(f"  [WARN] Source Han Serif SC 当前字重: {sorted(weights)}；缺 {', '.join(missing)}。")
        print("         仅有 Heavy(900) 会让正文整篇发黑并回退到文楷。安装完整字重：")
        print("         https://github.com/adobe-fonts/source-han-serif/releases （09_SourceHanSerifSC.zip）")
        print("         解压后设置 TYPST_FONT_PATHS=<字体目录> 再编译；或用 typst_doctor.py 自检。")
    else:
        print(f"  [OK] Source Han Serif SC 字重齐全: {sorted(weights)}（含 400/500/700）。")


def show_relevant_fonts(fam: dict[str, set[str]], sources: list[str]) -> None:
    print("\n=== 本机相关字体族与真实字重（来源：" + " + ".join(sources) + "）===")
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

    fam, sources = load_fonts()
    if not fam:
        print("\n提示：未检测到字体（未装 Python typst 包且无 TYPST_FONT_PATHS），跳过字体查询。")
        return 0
    show_relevant_fonts(fam, sources)
    check_serif_weights(fam)

    if not args.no_templates:
        paths = args.templates
        if paths is None:
            root = Path(__file__).resolve().parent.parent / "assets" / "templates"
            paths = sorted(root.glob("*.typ")) + sorted((root / "classic").glob("*.typ"))
        check_templates([Path(x) for x in paths], fam)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
