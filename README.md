# LLM Wiki

> Build a long-lived personal knowledge base where an LLM compiles raw sources into linked markdown pages.
>
> **Obsidian = IDE, LLM = programmer, wiki = codebase**

**Language:** [English](README.md) · [中文](README-zh.md)

![LLM Wiki preview](assets/llmwiki-preview.svg)

A distributable skill and starter template for people who want to turn books, articles, notes, and web pages into a maintainable markdown knowledge system instead of a pile of files.

---

## At a glance

- **Purpose:** build a personal knowledge base that behaves more like a codebase than a notebook pile
- **Core workflow:** `collect -> extract -> recon -> ingest -> query -> lint`
- **Output:** linked `source / concept / entity / comparison / chapter / decision` pages
- **Reading layer:** Obsidian
- **Execution model:** any coding agent that can run terminal commands and write files (Claude Code, Codex, OpenCode, …)

## What this repository contains

| Part | Purpose |
|---|---|
| `SKILL.md` | Main skill entrypoint |
| `references/` | Detailed operating docs |
| `templates/llmwiki-starter/` | Minimal starter vault |
| `scripts/init_llmwiki.sh` | Init script for macOS / Linux / WSL |
| `scripts/init_llmwiki.ps1` | Init script for Windows PowerShell |
| `agents/openai.yaml` | Optional UI metadata for skill-based environments |

## Why this workflow exists

Most note systems stop at collection. Most RAG systems stop at retrieval.

`LLM Wiki` is for incremental knowledge maintenance:

- raw files stay in `raw/`
- extraction artifacts stay in `raw/extracted/`
- durable knowledge pages live in `wiki/`
- Obsidian becomes the navigation layer, not the authoring engine

## What you get

- a reusable, GitHub-installable skill
- a starter repository skeleton for new personal knowledge bases
- a page model for source, concept, entity, comparison, chapter, and decision pages
- source import guidance for `pdf`, `html`, `md`, `txt`, `docx`, and `epub`
- Obsidian setup guidance for navigation, dashboards, and visual mapping

---

## Install

Pick the section that matches your coding agent. All three options end with the skill on disk and discoverable by your agent — invoke it by asking your agent to "use the llmwiki skill" (or with `/llmwiki` if your agent supports slash skills).

### Option 1 — Claude Code

Claude Code auto-discovers skills under `~/.claude/skills/<name>/SKILL.md`.

**macOS / Linux:**

```bash
mkdir -p ~/.claude/skills
git clone https://github.com/murphy0730/LLM-Wiki.git ~/.claude/skills/llmwiki
```

**Windows (PowerShell):**

```powershell
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.claude\skills" | Out-Null
git clone https://github.com/murphy0730/LLM-Wiki.git "$env:USERPROFILE\.claude\skills\llmwiki"
```

Restart Claude Code. The skill will appear in the available-skills list. Trigger it by asking the agent to "use the llmwiki skill" or by typing `/llmwiki` (when supported).

To install **per-project** instead of globally, clone into `<project>/.claude/skills/llmwiki/` and check it into the repo.

### Option 2 — Codex CLI

Codex can install this repository directly from GitHub with the built-in skill installer. This is the shortest tested path.

```bash
python ~/.codex/skills/.system/skill-installer/scripts/install-skill-from-github.py \
  --repo murphy0730/LLM-Wiki \
  --path . \
  --name llmwiki
```

If your local Codex setup does not expose that helper script, fall back to a plain clone:

```bash
mkdir -p ~/.codex/skills
git clone https://github.com/murphy0730/LLM-Wiki.git ~/.codex/skills/llmwiki
```

Windows PowerShell fallback:

```powershell
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.codex\skills" | Out-Null
git clone https://github.com/murphy0730/LLM-Wiki.git "$env:USERPROFILE\.codex\skills\llmwiki"
```

Then add this to your project's `AGENTS.md` (create the file at the project root if it doesn't exist):

```markdown
## llmwiki skill

When the user wants to build or maintain a knowledge base from raw sources,
follow the rules in `~/.codex/skills/llmwiki/SKILL.md`
(Windows: `%USERPROFILE%\.codex\skills\llmwiki\SKILL.md`).
```

### Option 3 — OpenCode

OpenCode reads project rules from `AGENTS.md` and per-user config from `~/.config/opencode/` (Linux/macOS) or `%APPDATA%\opencode\` (Windows).

It also documents compatibility with Claude-style rule files and `~/.claude/skills`, but the explicit `AGENTS.md` + dedicated install path below is clearer and easier to debug.

**macOS / Linux:**

```bash
mkdir -p ~/.config/opencode/skills
git clone https://github.com/murphy0730/LLM-Wiki.git ~/.config/opencode/skills/llmwiki
```

**Windows (PowerShell):**

```powershell
New-Item -ItemType Directory -Force -Path "$env:APPDATA\opencode\skills" | Out-Null
git clone https://github.com/murphy0730/LLM-Wiki.git "$env:APPDATA\opencode\skills\llmwiki"
```

Then reference the skill from your project's `AGENTS.md`:

```markdown
## llmwiki skill

When the user wants to build or maintain a long-lived knowledge base,
follow the rules in `~/.config/opencode/skills/llmwiki/SKILL.md`
(Windows: `%APPDATA%\opencode\skills\llmwiki\SKILL.md`).
```

### Option 4 — Manual / other agents

Any agent that reads a project rules file (`CLAUDE.md`, `AGENTS.md`, `GEMINI.md`, `.cursorrules`, …) can use this skill. Clone the repo wherever you like, then add a pointer line in your project rules file.

```bash
git clone https://github.com/murphy0730/LLM-Wiki.git
```

```powershell
git clone https://github.com/murphy0730/LLM-Wiki.git
```

---

## Quick start

Once the skill is installed, create a new wiki project from the starter template:

**macOS / Linux:**

```bash
bash ./scripts/init_llmwiki.sh ~/my-llmwiki
```

**Windows (PowerShell):**

```powershell
.\scripts\init_llmwiki.ps1 -Destination "$env:USERPROFILE\my-llmwiki"
```

Then:

1. Place source files under `raw/books/`, `raw/articles/`, or `raw/notes/`
2. Extract a source with your local extraction pipeline:

   ```bash
   python -m tools.extract raw/books/my-book.pdf
   ```

3. Ask your agent to run a recon pass
4. Ingest chapter by chapter or section by section
5. Query from `wiki/` first
6. Periodically lint and refactor the wiki structure

## Repository layout

```text
LLM-Wiki/
├── README.md
├── README-zh.md
├── SKILL.md
├── agents/openai.yaml
├── references/
├── scripts/
│   ├── init_llmwiki.sh    # macOS / Linux / WSL
│   └── init_llmwiki.ps1   # Windows PowerShell
└── templates/llmwiki-starter/
```

## Supported source types

- PDF
- HTML
- Markdown
- TXT
- DOCX
- EPUB

## Obsidian setup

Recommended core plugins:

- Backlinks
- Outline
- Page preview
- Graph view
- Canvas
- Properties view
- Workspaces
- Templates

Recommended community plugins:

- Dataview
- Omnisearch
- Excalidraw
- Homepage
- Style Settings
- Minimal Theme Settings

See [`references/obsidian-setup.md`](references/obsidian-setup.md) for full setup guidance.

## Example flow

```text
collect source -> extract -> inspect log -> recon -> ingest -> query -> lint
```

## Key references

- [`references/workflow.md`](references/workflow.md)
- [`references/source-import.md`](references/source-import.md)
- [`references/page-types.md`](references/page-types.md)
- [`references/obsidian-setup.md`](references/obsidian-setup.md)

The core rule is simple: do not treat the raw source as the final knowledge system. Compile it into maintainable pages.

## License

[MIT](LICENSE)
