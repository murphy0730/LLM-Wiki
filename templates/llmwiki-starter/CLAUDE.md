# LLM Wiki Project Rules

This project is a long-lived personal knowledge base.

## Mental Model

- Obsidian = IDE
- LLM = programmer
- wiki/ = codebase

## Layers

1. `raw/` is read-only input
2. `wiki/` is the maintained knowledge layer
3. `docs/` stores operating notes and tutorials

## Default Page Types

- `wiki/sources/`
- `wiki/concepts/`
- `wiki/entities/`
- `wiki/comparisons/`
- `wiki/chapters/`
- `wiki/decisions/`
- `wiki/index.md`
- `wiki/log.md`
- `wiki/glossary.md`
- `wiki/overview.md`

## Hard Rules

- Do not edit original files in `raw/`
- Preserve formulas when the source depends on them
- After each important formula, add `1-2` plain-language sentences
- Keep factual statements traceable to the source or extracted artifacts
- Prefer concept and decision pages when content is reusable

## Ingestion Rhythm

- recon once per source
- ingest chapter by chapter or section by section
- keep changes bounded
- update `index.md`, `log.md`, and `glossary.md` as part of ingestion

## If Your Agent Uses Another Rules File

If your agent does not read `CLAUDE.md`, copy this file into the agent's preferred project rules file.
