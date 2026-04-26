# LLM Wiki Starter

This is a minimal starter vault for building a long-lived personal knowledge base.

## First Run

1. Put source files into `raw/books`, `raw/articles`, or `raw/notes`
2. Extract them into `raw/extracted/<source-name>/`
3. Create a source map in `wiki/sources/`
4. Ingest into `wiki/chapters`, `wiki/concepts`, and related page types
5. Open the project root as an Obsidian vault

## Included Skeleton

```text
raw/    original sources and extracted artifacts
wiki/   maintained knowledge pages
docs/   operating notes
```

## Notes

- Keep `raw/` read-only
- Keep formulas when they matter
- Add plain-language explanations after important formulas
- Prefer durable pages over throwaway summaries

If you copied this starter from a GitHub-downloaded archive, run shell scripts with `bash ./scripts/init_llmwiki.sh ...` because some archive-based installers do not preserve executable bits.
