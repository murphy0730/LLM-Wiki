# Workflow

## Mental Model

This workflow treats a knowledge base like a codebase.

- `raw/` is the immutable input layer
- `wiki/` is the maintained output layer
- the LLM is the editor and refactoring engine
- Obsidian is the browsing IDE

The goal is not one-shot summarization. The goal is incremental compilation of knowledge into reusable pages.

## Repository Layers

```text
raw/        source files and extraction artifacts
wiki/       linked knowledge pages maintained by the agent
docs/       human-facing guides and operating notes
```

## Standard Flow

### 1. Collect

Place source files under:

- `raw/books/` for books and long PDFs
- `raw/articles/` for web articles and saved pages
- `raw/notes/` for notes, drafts, transcripts, and internal documents

### 2. Extract

Run a format-aware extractor. A simple convention is:

```bash
python -m tools.extract raw/books/my-book.pdf
```

Extraction should produce:

- `raw/extracted/<source-name>/meta.json`
- `raw/extracted/<source-name>/_extract.log`
- chapter or section markdown files
- optional figures

### 3. Recon

Before writing concept pages, build a source map.

Recon should answer:

- what kind of source this is
- who it is for
- what core concepts, entities, and decisions are likely worth creating
- what reading order is best

Typical outputs:

- `wiki/sources/<source-name>.md`
- planned pages added to `wiki/index.md`

### 4. Ingest

Ingest in bounded chunks.

Default:

- one chapter at a time
- split very long chapters by section
- write stable pages, not throwaway notes

Typical ingest outputs:

- chapter page in `wiki/chapters/`
- concept pages in `wiki/concepts/`
- entities in `wiki/entities/`
- comparison pages in `wiki/comparisons/`
- decision pages in `wiki/decisions/`
- updates to `wiki/index.md`, `wiki/log.md`, and `wiki/glossary.md`

### 5. Query

Answer from `wiki/` first, not from raw sources, unless the wiki is missing needed detail.

When an answer is repeatedly useful, backfill it as a durable page instead of repeating it in chat.

### 6. Lint

Periodically scan for:

- orphan pages
- missing backlinks
- missing glossary entries
- duplicated concepts
- outdated summaries
- opportunities to create decision pages

## When To Stop And Ask

Ask the user before proceeding only when:

- there are unexpected local edits in files you need to modify
- the source is malformed enough that multiple repair strategies are plausible
- the task would require destructive actions
- licensing or publication scope is unclear

Otherwise, prefer continuing and making reasonable assumptions.
