---
name: llmwiki
description: Use when building or maintaining a long-lived personal knowledge base where an LLM turns raw sources into linked markdown pages, especially when the workflow involves source ingestion, concept extraction, chapter summaries, decision pages, and Obsidian browsing.
---

# LLM Wiki

Turn a pile of source files into a maintainable markdown knowledge base.

## Use This Skill For

- Creating a personal knowledge base from scratch
- Ingesting `pdf`, `html`, `md`, `txt`, `docx`, or `epub` sources
- Maintaining linked `source / concept / entity / comparison / chapter / decision` pages
- Running an `extract -> recon -> ingest -> query -> lint` workflow
- Using Obsidian as the reading and navigation layer

## Core Model

- `raw/` stores original sources and extraction artifacts
- `wiki/` stores LLM-maintained knowledge pages
- Obsidian is the IDE for browsing, backlinks, graph, canvas, and dashboards

Do not treat raw files as the wiki. Compile them into stable pages.

## Default Workflow

1. Put new source files under `raw/books`, `raw/articles`, or `raw/notes`
2. Extract them into structured markdown
3. Run a recon pass to create the source map
4. Ingest chapter by chapter or section by section
5. Answer questions from `wiki/`, then backfill useful answers as pages
6. Periodically lint for missing links, stale pages, and duplicate concepts

## Hard Rules

- Keep `raw/` read-only
- Preserve important formulas when the source depends on them
- After each important formula, add `1-2` plain-language sentences explaining what it means
- Prefer durable concept and decision pages over one-off answers
- Every factual statement should point back to a source or extracted artifact

## Read These References

- Workflow details: [`references/workflow.md`](references/workflow.md)
- Source import guide: [`references/source-import.md`](references/source-import.md)
- Page skeletons: [`references/page-types.md`](references/page-types.md)
- Obsidian setup: [`references/obsidian-setup.md`](references/obsidian-setup.md)

## Starter Template

Use [`templates/llmwiki-starter/`](templates/llmwiki-starter/) as the minimal project skeleton.

If your agent supports project rule files under a different name than `CLAUDE.md`, copy the starter `CLAUDE.md` content into that agent's preferred project instruction file as well.
