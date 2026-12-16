#!/home/hunte-av/.local/share/doc-to-md-venv/bin/python
"""Token-efficient document-to-Markdown converter (pymupdf4llm + markitdown).

Converts PDFs and Office documents (.docx, .pptx, .xlsx, .html, etc.) to clean
Markdown on disk and prints only a compact metadata + heading-with-line-number
summary to stdout so AI agents never blow their context window.
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path


def parse_page_ranges(spec: str, total_pages: int) -> list[int]:
    """Parse 1-based page spec like '1-3,5,8-10' into sorted 0-based indices."""
    pages: set[int] = set()
    for part in spec.split(","):
        part = part.strip()
        if not part:
            continue
        if "-" in part:
            start_s, end_s = part.split("-", 1)
            start = max(1, int(start_s.strip()))
            end = min(total_pages, int(end_s.strip()))
            for p in range(start, end + 1):
                pages.add(p - 1)
        else:
            p = int(part)
            if 1 <= p <= total_pages:
                pages.add(p - 1)
    return sorted(pages)


def convert_with_pymupdf4llm(input_path: Path, pages_spec: str | None) -> tuple[str, int, str]:
    import pymupdf
    import pymupdf4llm

    with pymupdf.open(str(input_path)) as doc:
        total_pages = len(doc)

    if pages_spec:
        page_indices = parse_page_ranges(pages_spec, total_pages)
        if not page_indices:
            raise ValueError(f"Page range '{pages_spec}' matched no pages (total: {total_pages}).")
        md_text = pymupdf4llm.to_markdown(str(input_path), pages=page_indices)
        converted_label = pages_spec
    else:
        md_text = pymupdf4llm.to_markdown(str(input_path))
        converted_label = "all"

    return md_text, total_pages, converted_label


def convert_with_markitdown(input_path: Path) -> str:
    from markitdown import MarkItDown

    md = MarkItDown(enable_plugins=False)
    result = md.convert(str(input_path))
    return result.text_content or ""


def extract_headings(md_text: str, limit: int = 30) -> list[tuple[int, str]]:
    headings: list[tuple[int, str]] = []
    in_code_block = False
    for idx, line in enumerate(md_text.splitlines(), start=1):
        stripped = line.strip()
        if stripped.startswith("```"):
            in_code_block = not in_code_block
            continue
        if in_code_block:
            continue
        if re.match(r"^#{1,6}\s+\S", stripped):
            headings.append((idx, stripped[:100]))
            if len(headings) >= limit:
                break
    return headings


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Convert PDF/Office documents to clean Markdown without flooding stdout."
    )
    parser.add_argument("input", help="Path to source file (.pdf, .docx, .pptx, .xlsx, .html, etc.)")
    parser.add_argument("-o", "--out", help="Output .md path (default: <input_stem>.md next to source)")
    parser.add_argument(
        "--tmp",
        action="store_true",
        help="Write output to /tmp/doc2md/<stem>.md instead of next to the source file",
    )
    parser.add_argument(
        "--engine",
        choices=["auto", "pymupdf4llm", "markitdown"],
        default="auto",
        help="Conversion engine (default: auto -> pymupdf4llm for PDF, markitdown for others)",
    )
    parser.add_argument(
        "--pages",
        help="1-based page range for PDFs using pymupdf4llm (e.g. '1-5,10')",
    )
    parser.add_argument(
        "--stdout",
        action="store_true",
        help="Print full Markdown to stdout instead of compact summary",
    )
    args = parser.parse_args()

    input_path = Path(args.input).expanduser().resolve()
    if not input_path.is_file():
        print(f"ERROR: File not found: {input_path}", file=sys.stderr)
        return 1

    ext = input_path.suffix.lower()
    engine = args.engine
    if engine == "auto":
        engine = "pymupdf4llm" if ext == ".pdf" else "markitdown"

    if engine == "pymupdf4llm" and ext != ".pdf":
        print("INFO: pymupdf4llm is PDF-focused; falling back to markitdown.", file=sys.stderr)
        engine = "markitdown"

    total_pages: int | None = None
    converted_label = "all"

    if engine == "pymupdf4llm":
        md_text, total_pages, converted_label = convert_with_pymupdf4llm(input_path, args.pages)
    else:
        md_text = convert_with_markitdown(input_path)

    if args.out:
        out_path = Path(args.out).expanduser().resolve()
    elif args.tmp:
        out_dir = Path("/tmp/doc2md")
        out_dir.mkdir(parents=True, exist_ok=True)
        out_path = out_dir / f"{input_path.stem}.md"
    else:
        out_path = input_path.with_suffix(".md")

    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(md_text, encoding="utf-8")

    if args.stdout:
        print(md_text)
        return 0

    lines = md_text.splitlines()
    headings = extract_headings(md_text)

    print(f"Converted: {input_path} -> {out_path}")
    print(f"Engine: {engine}")
    if total_pages is not None:
        print(f"Pages: {total_pages} (converted: {converted_label})")
    print(f"Size: {len(md_text):,} chars | {len(lines):,} lines")
    if headings:
        print(f"Headings (first {len(headings)}):")
        for line_no, heading in headings:
            print(f"  L{line_no}: {heading}")
    else:
        preview = " ".join(l.strip() for l in lines[:5] if l.strip())[:180]
        print(f"Preview: {preview}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
