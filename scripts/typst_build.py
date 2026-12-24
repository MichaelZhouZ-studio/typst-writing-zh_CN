#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Typst 编译助手：优先使用 typst CLI，没有 CLI 时回退到 Python 的 typst 包。

用法:
    python typst_build.py doc.typ
    python typst_build.py doc.typ out.pdf
    python typst_build.py doc.typ --png --ppi 150
    python typst_build.py doc.typ --png "preview-{p}.png" --pages 1-3
    python typst_build.py doc.typ --watch
    python typst_build.py doc.typ --font-path ./fonts --package-path ./packages

退出码:
    0  成功（可能有警告）
    1  编译失败
    2  参数/环境错误

PDF 元数据：Typst 自己会写 标题 / 作者 / 主题 / 关键字 / 创建程序（/Title /Author
/Subject /Keywords /Creator），但不写「制作工具」（/Producer）。编译完成后若本机装有
PyMuPDF（pip install pymupdf），本脚本会把 /Producer 增量补成与 /Creator 相同的值；
没有该库或直接用 `typst compile` 时，制作工具一栏保持为空，其余字段不受影响。
"""

from __future__ import annotations

import argparse
import shutil
import subprocess
import sys
import time
from pathlib import Path

for _stream in (sys.stdout, sys.stderr):
    if hasattr(_stream, "reconfigure"):
        try:
            _stream.reconfigure(encoding="utf-8")
        except Exception:  # noqa: BLE001
            pass

PNG_SUFFIXES = {".png"}


def eprint(*args: object) -> None:
    print(*args, file=sys.stderr)


def find_cli() -> str | None:
    for name in ("typst", "typst.exe"):
        path = shutil.which(name)
        if path:
            return path
    return None


def ensure_parent(path: Path) -> None:
    if path.parent and not path.parent.exists():
        path.parent.mkdir(parents=True, exist_ok=True)


def normalize_png_output(output: str) -> str:
    """多页 PNG 必须包含 {p}，否则只导出第一页且后续被覆盖。"""
    p = Path(output)
    if "{p}" in p.name:
        return output
    if p.suffix.lower() in PNG_SUFFIXES:
        return str(p.with_name(p.stem + "-{p}" + p.suffix))
    return output


def fill_pdf_producer(pdf_path: Path) -> None:
    """把 PDF 的「制作工具」(/Producer) 补成与「创建程序」(/Creator) 相同。

    Typst 只写 /Creator（如 "Typst 0.15.1"），不写 /Producer，PDF 属性栏里
    制作工具一栏就是空的。用 PyMuPDF 增量保存补上，不重排页面、不动其他元数据。
    没装 PyMuPDF 时静默跳过（不影响编译结果）。
    """
    try:
        if not pdf_path.exists():
            return
        try:
            import pymupdf as fitz  # type: ignore
        except ImportError:
            import fitz  # type: ignore
        doc = fitz.open(str(pdf_path))
        try:
            md = dict(doc.metadata or {})
            if md.get("producer"):
                return
            md["producer"] = md.get("creator") or "Typst"
            doc.set_metadata(md)
            doc.save(
                str(pdf_path),
                incremental=True,
                encryption=fitz.PDF_ENCRYPT_KEEP,
            )
        finally:
            doc.close()
    except ImportError:
        pass
    except Exception as exc:  # noqa: BLE001 - 元数据补写失败不应影响编译结果
        eprint(f"提示：未能补写 PDF 制作工具（/Producer）：{exc}")


def run_cli(args: argparse.Namespace, cli: str, output: str | None) -> int:
    cmd = [cli, "compile", args.input]
    if output:
        cmd.append(output)
    if args.png:
        cmd += ["--format", "png"]
        if args.ppi:
            cmd += ["--ppi", str(args.ppi)]
    if args.pages:
        cmd += ["--pages", args.pages]
    if args.root:
        cmd += ["--root", args.root]
    for fp in args.font_path or []:
        cmd += ["--font-path", fp]
    if args.package_path:
        cmd += ["--package-path", args.package_path]
    if args.watch:
        cmd[1] = "watch"

    print("$ " + " ".join(cmd))
    try:
        proc = subprocess.run(cmd, check=False)
    except OSError as exc:
        eprint(f"无法启动 typst CLI: {exc}")
        return 2
    if proc.returncode != 0:
        return 1
    if not args.png and not args.watch and output:
        fill_pdf_producer(Path(output))
    return 0


def run_python(args: argparse.Namespace, output: str | None) -> int:
    try:
        import typst  # type: ignore
    except ImportError:
        eprint("未找到 typst CLI，也未安装 Python 包。")
        eprint("  pip install typst    # 或安装官方 CLI: https://typst.app/")
        return 2

    if args.watch:
        eprint("Python 回退模式不支持 --watch；请安装 CLI 或改用编辑器预览。")
        # 仍然先编译一次，方便使用

    kwargs: dict[str, object] = {"pretty": True}
    if args.png:
        kwargs["format"] = "png"
        if args.ppi:
            kwargs["ppi"] = args.ppi
    if args.root:
        kwargs["root"] = args.root
    if args.font_path:
        kwargs["font_paths"] = list(args.font_path)
    if args.package_path:
        kwargs["package_path"] = args.package_path

    if output:
        ensure_parent(Path(output))

    print(f"[python] typst.compile({args.input!r}, {output!r}, {kwargs})")
    try:
        result, warnings = typst.compile_with_warnings(args.input, output, **kwargs)
    except Exception as exc:  # noqa: BLE001 - 需要把 Typst 诊断原样展示
        eprint("编译失败：")
        eprint(str(exc))
        return 1

    if warnings:
        print(f"编译完成，但有 {len(warnings)} 条警告：", file=sys.stderr)
        for w in warnings:
            message = getattr(w, "message", None) or str(w)
            eprint(f"  - {message}")
            diagnostic = getattr(w, "diagnostic", None)
            if diagnostic:
                eprint("    " + str(diagnostic).replace("\n", "\n    ").rstrip())
    else:
        print("编译成功，无警告。")

    if result is None and warnings:
        # compile_with_warnings 在只有警告时返回 (bytes, warnings)；
        # 返回 None 通常意味着编译器没有产生输出。
        eprint("注意：编译器没有返回输出数据，请检查输出路径。")
        return 1
    if not args.png and output:
        fill_pdf_producer(Path(output))
    return 0


def build_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(
        description="编译 Typst 文档（CLI 优先，Python 包回退）",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog=__doc__,
    )
    p.add_argument("input", help="输入 .typ 文件")
    p.add_argument("output", nargs="?", default=None, help="输出文件；PNG 多页请写 {p}")
    p.add_argument("--png", action="store_true", help="导出 PNG 而不是 PDF")
    p.add_argument("--ppi", type=int, default=None, help="PNG 分辨率，默认 144")
    p.add_argument("--pages", default=None, help="只导出部分页，如 1-3,5")
    p.add_argument("--root", default=None, help="项目根目录（路径解析基准）")
    p.add_argument(
        "--font-path",
        action="append",
        default=None,
        help="追加字体目录，可重复",
    )
    p.add_argument("--package-path", default=None, help="追加包目录")
    p.add_argument("--watch", action="store_true", help="监听改动自动重编译（需 CLI）")
    return p


def main(argv: list[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    if not Path(args.input).exists():
        eprint(f"输入文件不存在：{args.input}")
        return 2
    if args.ppi is None:
        args.ppi = 144

    output = args.output
    if args.png:
        if output is None:
            stem = Path(args.input).stem
            output = f"{stem}-{{p}}.png"
        output = normalize_png_output(output)
    elif output is None:
        output = str(Path(args.input).with_suffix(".pdf"))

    cli = find_cli()
    if cli:
        return run_cli(args, cli, output)
    return run_python(args, output)


if __name__ == "__main__":
    raise SystemExit(main())
