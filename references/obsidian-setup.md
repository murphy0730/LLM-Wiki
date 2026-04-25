# Obsidian Setup

## Core Plugins To Enable

- Backlinks
- Outline
- Page preview
- Graph view
- Canvas
- Properties view
- Workspaces
- Templates

These provide the minimum navigation and structure layer for an LLM-maintained wiki.

## Recommended Community Plugins

### Dataview

Use for dynamic indexes, dashboards, and topic lists.

Example:

```dataview
TABLE updated
FROM "wiki/concepts"
SORT updated DESC
LIMIT 20
```

### Omnisearch

Use when the vault grows large and the default search becomes too weak.

### Excalidraw

Use for:

- concept maps
- process diagrams
- decision flows
- system relationship sketches

### Homepage

Use to open the vault on `wiki/index.md` or a custom dashboard page.

### Style Settings

Use to tune typography, tables, callouts, and Dataview output styling.

### Minimal Theme Settings

Use if you choose the `Minimal` theme.

## Recommended Presentation Setup

- Theme: `Minimal`
- Homepage: `wiki/index.md` or a custom `dashboard.md`
- Right sidebar: `Backlinks + Outline`
- Local Graph enabled for concept pages

## Suggested Dashboard Blocks

All sources:

```dataview
TABLE author, updated, status
FROM "wiki/sources"
SORT updated DESC
```

All decision pages:

```dataview
LIST
FROM "wiki/decisions"
SORT file.name ASC
```

Recent concepts:

```dataview
TABLE updated
FROM "wiki/concepts"
SORT updated DESC
LIMIT 20
```
