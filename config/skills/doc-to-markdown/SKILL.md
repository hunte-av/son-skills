---
name: doc-to-markdown
description: Converts PDF, DOCX, PPTX, XLSX, and HTML documents into clean, token-efficient Markdown on disk using pymupdf4llm (for PDFs) and Microsoft markitdown (for Office/general formats). Use this BEFORE reading large PDFs or Office files so you only load the exact lines/sections needed instead of wasting tokens on raw binary documents.
---

# Doc-to-Markdown (Token-Efficient Document Reader)

Use this skill whenever the user asks you to read, analyze, summarize, or extract information from a `.pdf`, `.docx`, `.pptx`, `.xlsx`, or `.html` file without burning context tokens.

## Why This Workflow Saves Tokens
1. Converts the document **on disk** into lightweight Markdown.
2. Prints **only** a compact summary (output `.md` path, page count, character/line count, and heading TOC with line numbers `L<num>`).
3. You then read **only the relevant line ranges** with `read_file(Path=..., StartLine=..., EndLine=...)` or search inside the `.md` file instead of ingesting the entire raw PDF.

## Quick Usage

Run the converter via `doc2md` (installed in `~/.local/bin/doc2md`) or directly through the venv script:

```bash
# Convert a PDF (uses pymupdf4llm by default) into /tmp/doc2md/<name>.md
doc2md "/path/to/document.pdf" --tmp

# Convert only specific 1-based pages of a large PDF
doc2md "/path/to/large-book.pdf" --pages 1-5,12-15 --tmp

# Convert next to the original file (creates document.md)
doc2md "/path/to/document.pdf"

# Convert Word / PowerPoint / Excel (automatically uses Microsoft markitdown)
doc2md "/path/to/report.docx" --tmp
doc2md "/path/to/slides.pptx" --tmp
doc2md "/path/to/data.xlsx" --tmp

# Force a specific engine if needed
doc2md "/path/to/file.pdf" --engine markitdown --tmp
```

## Recommended Agent Procedure
1. **Convert first** with `--tmp` (unless the user asked to save the `.md` permanently next to the source file or at a custom `-o` path).
2. **Inspect the compact TOC** printed to stdout (`L<line>: # Heading`).
3. **Read selectively** using `read_file` on specific line ranges or grep/search the generated `.md` file for keywords.
4. **Never pass `--stdout`** on large files unless the file is tiny (< 100 lines).

## Installed Engines
- **PDF default:** `pymupdf4llm` (layout-aware, preserves headings/tables, supports `--pages`, zero ML model downloads).
- **Universal / Office:** `markitdown` (`microsoft/markitdown`, handles `.docx`, `.pptx`, `.xlsx`, `.html`, `.csv`, and PDF fallback).
- **Virtualenv location:** `~/.local/share/doc-to-md-venv`
