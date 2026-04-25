# How To Add New Sources

## Short Version

1. Put the file into `raw/books`, `raw/articles`, or `raw/notes`
2. Extract it into `raw/extracted/<source-name>/`
3. Check `meta.json` and `_extract.log`
4. Create `wiki/sources/<source-name>.md`
5. Ingest the source in bounded chunks
6. Update `wiki/index.md`, `wiki/log.md`, and `wiki/glossary.md`

## Source Types

Supported workflow:

- PDF
- HTML
- Markdown
- TXT
- DOCX
- EPUB

## Good Practice

- Do not treat raw files as finished wiki pages
- Keep formulas when they matter
- Add white-space, headings, and page structure when extraction is weak
- Prefer stable concept and decision pages over chat-only answers
