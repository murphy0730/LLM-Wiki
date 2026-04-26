# LLM Wiki

> 让 LLM 把原始资料编译成互相链接的 markdown 知识页,沉淀成长期可维护的个人知识库。
>
> **Obsidian = IDE,LLM = 程序员,wiki = 代码库**

**语言:** [English](README.md) · [中文](README-zh.md)

![LLM Wiki 预览图](assets/llmwiki-preview.svg)

一个可分发的 skill 和 starter 模板,适合想把书、文章、笔记、网页变成可维护的 markdown 知识系统(而不是一堆零散文件)的人。

---

## 一眼看懂

- **目标:** 把个人知识库做成更像“代码库”而不是“文件堆”
- **核心流程:** `收集 -> 提取 -> recon -> ingest -> query -> lint`
- **产出页面:** `source / concept / entity / comparison / chapter / decision`
- **浏览层:** Obsidian
- **执行前提:** 任意能运行终端命令并写文件的代码代理(Claude Code、Codex、OpenCode 等)

## 这个仓库里有什么

| 组成 | 作用 |
|---|---|
| `SKILL.md` | skill 主入口 |
| `references/` | 详细操作文档 |
| `templates/llmwiki-starter/` | 最小 starter vault |
| `scripts/init_llmwiki.sh` | macOS / Linux / WSL 初始化脚本 |
| `scripts/init_llmwiki.ps1` | Windows PowerShell 初始化脚本 |
| `agents/openai.yaml` | 在支持 skill UI 的环境里提供元信息 |

## 为什么要这样组织

大多数笔记系统停在“收集”,大多数 RAG 系统停在“检索”。

`LLM Wiki` 的重点是持续维护:

- 原始文件留在 `raw/`
- 提取产物留在 `raw/extracted/`
- 稳定知识页留在 `wiki/`
- Obsidian 负责浏览和导航,而不是负责知识编译

## 你会得到什么

- 一个可通过 GitHub 分发的 skill
- 一套适合新建个人知识库的 starter 仓库骨架
- 一套 `source / concept / entity / comparison / chapter / decision` 页面模型
- 针对 `pdf / html / md / txt / docx / epub` 的导入指导
- 一套 Obsidian 的导航、仪表盘和可视化建议

---

## 安装

按你正在用的代理选一节执行。三种方式装完后,skill 就在磁盘上、并且能被代理识别 —— 在对话里说“用 llmwiki skill”即可调用,如果你的代理支持斜杠命令也可以打 `/llmwiki`。

### 方式 1 —— Claude Code

Claude Code 会自动发现 `~/.claude/skills/<name>/SKILL.md` 下的 skill。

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

重启 Claude Code,skill 就会出现在可用列表里。直接说“用 llmwiki skill”或在支持的环境里输入 `/llmwiki`。

如果只想给某个项目装,把 skill clone 到 `<项目>/.claude/skills/llmwiki/` 并随项目一起提交即可。

### 方式 2 —— Codex CLI

Codex 可以直接用内置的 GitHub skill 安装脚本把这个仓库装下来。这是我刚实际跑通的最短路径。

```bash
python ~/.codex/skills/.system/skill-installer/scripts/install-skill-from-github.py \
  --repo murphy0730/LLM-Wiki \
  --path . \
  --name llmwiki
```

如果你本地的 Codex 环境没有暴露这个 helper script，再退回普通 clone:

```bash
mkdir -p ~/.codex/skills
git clone https://github.com/murphy0730/LLM-Wiki.git ~/.codex/skills/llmwiki
```

Windows PowerShell 的 fallback:

```powershell
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.codex\skills" | Out-Null
git clone https://github.com/murphy0730/LLM-Wiki.git "$env:USERPROFILE\.codex\skills\llmwiki"
```

然后在项目根的 `AGENTS.md` 里加一段(没有就新建):

```markdown
## llmwiki skill

当用户要求基于原始资料构建或维护知识库时,
请按 `~/.codex/skills/llmwiki/SKILL.md` 里的规则执行
(Windows 路径: `%USERPROFILE%\.codex\skills\llmwiki\SKILL.md`)。
```

### 方式 3 —— OpenCode

OpenCode 也用 `AGENTS.md` 读取项目规则,并把用户级配置放在 `~/.config/opencode/`(macOS/Linux)或 `%APPDATA%\opencode\`(Windows)。

它的文档也提到兼容 Claude 风格的规则文件和 `~/.claude/skills`,但为了路径和行为更清楚,这里仍然推荐显式的 `AGENTS.md` + 独立安装目录方式。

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

再在项目的 `AGENTS.md` 里指过去:

```markdown
## llmwiki skill

当用户要求构建或维护长期知识库时,
请按 `~/.config/opencode/skills/llmwiki/SKILL.md` 里的规则执行
(Windows 路径: `%APPDATA%\opencode\skills\llmwiki\SKILL.md`)。
```

### 方式 4 —— 手动 / 其他代理

任何能读取项目规则文件(`CLAUDE.md`、`AGENTS.md`、`GEMINI.md`、`.cursorrules` 等)的代理都能用这套 skill。把仓库 clone 到任意路径,在你的项目规则文件里加一行指过去就行。

```bash
git clone https://github.com/murphy0730/LLM-Wiki.git
```

```powershell
git clone https://github.com/murphy0730/LLM-Wiki.git
```

---

## 快速开始

skill 装好之后,用 starter 模板创建一个新的知识库目录:

**macOS / Linux:**

```bash
bash ./scripts/init_llmwiki.sh ~/my-llmwiki
```

**Windows (PowerShell):**

```powershell
.\scripts\init_llmwiki.ps1 -Destination "$env:USERPROFILE\my-llmwiki"
```

接下来:

1. 把源文件放到 `raw/books/`、`raw/articles/` 或 `raw/notes/`
2. 用本地提取流程处理一个源:

   ```bash
   python -m tools.extract raw/books/my-book.pdf
   ```

3. 让代理先做 recon
4. 再按章或按节 ingest
5. 优先从 `wiki/` 查询和回填
6. 定期做 lint 和结构整理

## 仓库结构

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

## 支持的输入格式

- PDF
- HTML
- Markdown
- TXT
- DOCX
- EPUB

## Obsidian 建议

建议开启的核心插件:

- Backlinks
- Outline
- Page preview
- Graph view
- Canvas
- Properties view
- Workspaces
- Templates

建议安装的社区插件:

- Dataview
- Omnisearch
- Excalidraw
- Homepage
- Style Settings
- Minimal Theme Settings

完整说明见 [`references/obsidian-setup.md`](references/obsidian-setup.md)。

## 流程示意

```text
收集源 -> 提取 -> 检查日志 -> recon -> ingest -> query -> lint
```

## 关键参考文档

- [`references/workflow.md`](references/workflow.md)
- [`references/source-import.md`](references/source-import.md)
- [`references/page-types.md`](references/page-types.md)
- [`references/obsidian-setup.md`](references/obsidian-setup.md)

核心原则只有一句:不要把原始源直接当成最终知识库,而要把它编译成可维护、可检索、可继续扩展的 wiki 页面。

## 许可证

[MIT](LICENSE)
