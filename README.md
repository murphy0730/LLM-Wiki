# LLM Wiki

> Build a long-lived personal knowledge base where an LLM compiles raw sources into linked markdown pages.
>
> **Obsidian = IDE, LLM = programmer, wiki = codebase**

A distributable skill and starter template for people who want to turn books, articles, notes, and web pages into a maintainable markdown knowledge system instead of a pile of files.

---

## English

### At a glance

- **Purpose:** build a personal knowledge base that behaves more like a codebase than a notebook pile
- **Core workflow:** `collect -> extract -> recon -> ingest -> query -> lint`
- **Output:** linked `source / concept / entity / comparison / chapter / decision` pages
- **Reading layer:** Obsidian
- **Execution model:** any coding agent that can run terminal commands and write files

### What this repository contains

| Part | Purpose |
|---|---|
| `SKILL.md` | Main skill entrypoint |
| `references/` | Detailed operating docs |
| `templates/llmwiki-starter/` | Minimal starter vault |
| `scripts/init_llmwiki.sh` | Copies the starter into a new directory |
| `agents/openai.yaml` | Optional UI metadata for skill-based environments |

### Why this workflow exists

Most note systems stop at collection. Most RAG systems stop at retrieval.

`LLM Wiki` is for incremental knowledge maintenance:

- raw files stay in `raw/`
- extraction artifacts stay in `raw/extracted/`
- durable knowledge pages live in `wiki/`
- Obsidian becomes the navigation layer, not the authoring engine

### What you get

- a reusable GitHub-installable skill
- a starter repository skeleton for new personal knowledge bases
- a page model for source, concept, entity, comparison, chapter, and decision pages
- source import guidance for `pdf`, `html`, `md`, `txt`, `docx`, and `epub`
- Obsidian setup guidance for navigation, dashboards, and visual mapping

### Install

#### Option A: Install as a skill from GitHub

If your coding agent supports GitHub-installed skills, install this repository as a skill and load it when you want to create or maintain an LLM-based wiki.

#### Option B: Clone and use manually

```bash
git clone https://github.com/murphy0730/LLM-Wiki.git
cd LLM-Wiki
```

### Quick start

1. Create a new wiki project from the starter template:

```bash
./scripts/init_llmwiki.sh ~/my-llmwiki
```

2. Open the new directory and place source files under:

```text
raw/books/
raw/articles/
raw/notes/
```

3. Extract a source with your local extraction pipeline:

```bash
python -m tools.extract raw/books/my-book.pdf
```

4. Use your agent to run a recon pass
5. Ingest chapter by chapter or section by section
6. Query from `wiki/` first
7. Periodically lint and refactor the wiki structure

### Repository layout

```text
LLM-Wiki/
├── README.md
├── SKILL.md
├── agents/openai.yaml
├── references/
├── scripts/init_llmwiki.sh
└── templates/llmwiki-starter/
```

### Supported source types

- PDF
- HTML
- Markdown
- TXT
- DOCX
- EPUB

### Obsidian setup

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

### Example flow

```text
collect source -> extract -> inspect log -> recon -> ingest -> query -> lint
```

### Key references

- [`references/workflow.md`](references/workflow.md)
- [`references/source-import.md`](references/source-import.md)
- [`references/page-types.md`](references/page-types.md)
- [`references/obsidian-setup.md`](references/obsidian-setup.md)

The core rule is simple: do not treat the raw source as the final knowledge system. Compile it into maintainable pages.

---

## 中文

### 一眼看懂

- **目标：** 把个人知识库做成更像“代码库”而不是“文件堆”
- **核心流程：** `收集 -> 提取 -> recon -> ingest -> query -> lint`
- **产出页面：** `source / concept / entity / comparison / chapter / decision`
- **浏览层：** Obsidian
- **执行前提：** 任意能运行终端命令并写文件的代码代理

### 这个仓库里有什么

| 组成 | 作用 |
|---|---|
| `SKILL.md` | skill 主入口 |
| `references/` | 详细操作文档 |
| `templates/llmwiki-starter/` | 最小 starter vault |
| `scripts/init_llmwiki.sh` | 把 starter 复制到新目录 |
| `agents/openai.yaml` | 在支持 skill UI 的环境里提供元信息 |

### 为什么要这样组织

大多数笔记系统停在“收集”，大多数 RAG 系统停在“检索”。

`LLM Wiki` 的重点是持续维护：

- 原始文件留在 `raw/`
- 提取产物留在 `raw/extracted/`
- 稳定知识页留在 `wiki/`
- Obsidian 负责浏览和导航，而不是负责知识编译

### 你会得到什么

- 一个可通过 GitHub 分发的 skill
- 一套适合新建个人知识库的 starter 仓库骨架
- 一套 `source / concept / entity / comparison / chapter / decision` 页面模型
- 针对 `pdf / html / md / txt / docx / epub` 的导入指导
- 一套 Obsidian 的导航、仪表盘和可视化建议

### 安装方式

#### 方式 A：作为 GitHub skill 安装

如果你的代码代理支持从 GitHub 安装 skill，可以直接把这个仓库作为 skill 安装并调用。

#### 方式 B：手动 clone 使用

```bash
git clone https://github.com/murphy0730/LLM-Wiki.git
cd LLM-Wiki
```

### 快速开始

1. 先用 starter 模板创建一个新的知识库目录：

```bash
./scripts/init_llmwiki.sh ~/my-llmwiki
```

2. 把源文件放到：

```text
raw/books/
raw/articles/
raw/notes/
```

3. 用你本地的提取流程处理一个源：

```bash
python -m tools.extract raw/books/my-book.pdf
```

4. 让代理先做 recon
5. 再按章或按节 ingest
6. 优先从 `wiki/` 查询和回填
7. 定期做 lint 和结构整理

### 仓库结构

```text
LLM-Wiki/
├── README.md
├── SKILL.md
├── agents/openai.yaml
├── references/
├── scripts/init_llmwiki.sh
└── templates/llmwiki-starter/
```

### 支持的输入格式

- PDF
- HTML
- Markdown
- TXT
- DOCX
- EPUB

### Obsidian 建议

建议开启的核心插件：

- Backlinks
- Outline
- Page preview
- Graph view
- Canvas
- Properties view
- Workspaces
- Templates

建议安装的社区插件：

- Dataview
- Omnisearch
- Excalidraw
- Homepage
- Style Settings
- Minimal Theme Settings

完整说明见 [`references/obsidian-setup.md`](references/obsidian-setup.md)。

### 流程示意

```text
收集源 -> 提取 -> 检查日志 -> recon -> ingest -> query -> lint
```

### 关键参考文档

- [`references/workflow.md`](references/workflow.md)
- [`references/source-import.md`](references/source-import.md)
- [`references/page-types.md`](references/page-types.md)
- [`references/obsidian-setup.md`](references/obsidian-setup.md)

核心原则只有一句：不要把原始源直接当成最终知识库，而要把它编译成可维护、可检索、可继续扩展的 wiki 页面。
