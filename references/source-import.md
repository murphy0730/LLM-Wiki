# Source Import Guide

## Supported Source Types

This workflow is designed for:

- `pdf`
- `html`
- `md` / `markdown`
- `txt`
- `docx`
- `epub`

If you have an old `.doc` file, convert it to `.docx` first.

## Where To Put Files

```text
raw/books/      books, textbooks, long PDFs, EPUBs
raw/articles/   web pages, blog posts, saved HTML, article markdown
raw/notes/      personal notes, transcripts, meeting notes, drafts
raw/assets/     images, diagrams, screenshots, attachments
```

## Extraction Pattern

Use a single extraction entrypoint when possible:

```bash
python -m tools.extract <source-path>
```

Examples:

```bash
python -m tools.extract raw/books/factory-physics.pdf
python -m tools.extract raw/articles/a-blog-post.md
python -m tools.extract raw/articles/saved-page.html
python -m tools.extract raw/notes/interview.docx
python -m tools.extract raw/notes/transcript.txt
```

## What To Check After Extraction

Always review:

- `meta.json`
- `_extract.log`
- two or three extracted markdown files

Look for:

- chapter boundaries
- title quality
- encoding problems
- missing pages
- implausible figure counts
- low language ratio for the expected language

## Format Notes

## PDF

Use for books, papers, manuals, and slide decks.

Best practice:

- extract first
- inspect log and chapter boundaries
- ingest incrementally, not all at once
- preserve formulas when they carry meaning

## HTML

Use for saved web pages.

Best practice:

- save the page locally first
- keep title, author, URL, and date if available
- treat HTML as raw source, not final wiki content

## Markdown

Use for clipped articles and structured notes.

Best practice:

- keep heading structure clean
- use H1 headings if you want easy section splitting

## TXT

Use for transcripts, OCR output, and plain text notes.

Best practice:

- add headings before extraction if the file is long
- expect weaker automatic segmentation

## DOCX

Use for reports, notes, meeting writeups, and drafts.

Best practice:

- normalize heading styles before extraction
- inspect tables after extraction because they can flatten badly

## EPUB

Use for structured ebooks.

Best practice:

- chapter boundaries are usually cleaner than OCR PDFs
- still inspect footnotes, figures, and callouts
