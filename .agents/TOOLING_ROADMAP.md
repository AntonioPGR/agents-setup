# Tooling, Skills, Hooks & MCP Installation Roadmap

> [!IMPORTANT]
> **AGENT PROTOCOL — REUSE & VERSION CHECK FIRST**
> Many tools, skills, and MCP servers in this roadmap evolve rapidly. Before installing anything from scratch:
> 1. **Check if already installed globally or locally**: Inspect `~/.claude/skills`, `.cursor/skills`, `.agents/skills`, `uv tool list`, `npm list -g`, `claude mcp list`, and `claude plugin list`.
> 2. **Reuse existing installations** whenever present so you do not duplicate binaries or overwrite custom local tweaks.
> 3. **Verify upstream for updates or breaking changes**: Run `git -C <skill-dir> fetch && git -C <skill-dir> status -uno` (for git-cloned skills), `npx skills update` / `uv tool upgrade <pkg>`, or check the repository's latest `README.md` on GitHub if a command flag or hook syntax has changed.

---

## Tier 1: Mandatory Core Setup (Install & Verify on EVERY Project)

These tools are required across all projects. During project initialization, the agent must verify they are active, up to date, and wired into the repository.

### 1. Graphify (`https://github.com/Graphify-Labs/graphify`)
- **Purpose**: Deterministic AST-based knowledge graph (`graph.json` + `GRAPH_REPORT.md`) of code, docs, schemas, and configs.
- **Mandatory Agent Rule**:
  - **ALWAYS read `GRAPH_REPORT.md` / query `graph.json` FIRST** to understand project structure, dependencies, and call edges **before** reading raw source code files.
  - Ensure Graphify runs as a **Git hook** (both `pre-commit` and `post-commit` so the graph is always fresh before/after commits).
- **Check / Reuse / Update**:
  ```bash
  # Check if installed
  which graphify && graphify --version
  # Install or upgrade via uv (note: PyPI package is 'graphifyy' with two y's, CLI is 'graphify')
  uv tool install "graphifyy[all]" || uv tool upgrade graphifyy
  ```
- **Project Hook & Skill Setup**:
  ```bash
  # Register skill with the coding assistant
  graphify install
  # Install git hooks in the project repo
  graphify hook install
  ```
  *Pre-commit enforcement*: If `graphify hook install` only creates `post-commit` in the current version, also wire `.git/hooks/pre-commit` (or `.pre-commit-config.yaml` / Husky) to run `graphify build` (or `graphify update`) so the graph is guaranteed up-to-date before every commit.

---

### 2. pdf2md-skill (`https://github.com/yuhaoliu7456/pdf2md-skill`)
- **Purpose**: LLM-vision-powered PDF to structured Markdown converter (preserves equations, tables, and figures).
- **Mandatory Agent Rule**:
  - **NEVER read raw `.pdf` files directly.**
  - Whenever a PDF is referenced or added to the repo, first run `pdf2md-skill` to convert it into `.agents/docs/converted-pdfs/<name>.md`, then read the generated `.md` file.
- **Check / Reuse / Update**:
  ```bash
  # Check existing global skill & update if already cloned
  if [ -d "$HOME/.claude/skills/pdf2md-skill/.git" ]; then
    git -C "$HOME/.claude/skills/pdf2md-skill" pull --ff-only
  else
    git clone https://github.com/yuhaoliu7456/pdf2md-skill.git "$HOME/.claude/skills/pdf2md-skill"
  fi
  ```

---

### 3. Context7 (`https://context7.com/`)
- **Purpose**: Up-to-date, version-accurate documentation and code examples via MCP / CLI so the agent never hallucinates outdated library APIs.
- **Check / Reuse / Update**:
  ```bash
  # Check or run interactive/automated MCP setup
  npx ctx7@latest setup
  # Or target Claude Code / Cursor specifically:
  # npx ctx7@latest setup --claude
  # npx ctx7@latest setup --cursor
  ```

---

### 4. Graphite CLI (`https://graphite.dev/` — `gt`)
- **Purpose**: Stacked PRs, clean branch management, and fast code review workflows.
- **Check / Reuse / Update**:
  ```bash
  # Check if gt is installed
  which gt && gt --version
  # Install or upgrade via npm or Homebrew
  npm install -g @withgraphite/graphite-cli@stable
  # Initialize inside git repository
  gt init
  ```

---

### 5. Core Agent Workflow Harnesses (`claude-code-setup`, `superpowers`, `ECC`)
These three provide foundational agent engineering workflows (planning, TDD, subagents, harness optimization, and repository setup).

#### A. Anthropic Official `claude-code-setup` (`https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-code-setup`)
- **Install / Update**:
  ```bash
  claude plugin marketplace add anthropics/claude-plugins-official
  claude plugin install claude-code-setup@claude-plugins-official
  ```

#### B. Obra `superpowers` (`https://github.com/obra/superpowers`)
- **Install / Update**:
  ```bash
  npx skills add obra/superpowers --skill superpowers
  # Or inside Claude Code:
  # /plugin marketplace add obra/superpowers-marketplace
  # /plugin install superpowers@superpowers-marketplace
  ```

#### C. Affaan-m `ECC` — Everything Claude Code (`https://github.com/affaan-m/ECC`)
- **Install / Update**:
  ```bash
  npx skills add affaan-m/everything-claude-code --skill ecc
  # Or universal interactive setup:
  # npx ecc-universal@latest setup
  ```

---

### 6. Token Efficiency & Context Optimization (`Ponytail`, `Headroom`)

These tools drastically reduce token consumption, context bloat, and over-engineered output across **every** project.

#### A. Ponytail (`https://ponytail.dev/` — `DietrichGebert/ponytail`)
- **Purpose**: "The lazy senior dev for your AI agent." Enforces the 6-step YAGNI decision ladder (Does this need to exist? -> Is it already in the codebase? -> Stdlib? -> Native platform? -> Existing dep? -> One-liner?) plus token/cost tracking (`/ponytail-review`, `/ponytail-audit`). Cuts output token usage and code bloat dramatically without cutting validation, security, or error handling.
- **Check / Reuse / Update**:
  ```bash
  # Via Skills CLI
  npx skills add DietrichGebert/ponytail --skill ponytail --agent claude-code
  # Or inside Claude Code:
  # /plugin marketplace add DietrichGebert/ponytail
  # /plugin install ponytail@ponytail
  ```

#### B. Headroom (`https://github.com/headroomlabs-ai/headroom`)
- **Purpose**: Context optimization layer & MCP server that intercepts and compresses bulky tool outputs, code reads, logs, and RAG chunks before they consume LLM context window tokens.
- **Check / Reuse / Update**:
  ```bash
  which headroom && headroom --version
  uv tool install "headroom-ai[all]" || uv tool upgrade headroom-ai
  headroom mcp install
  ```

---

### 7. Universal Engineering & Documentation Quality (`Addy Osmani Skills`, `Humanizer`)

#### A. Addy Osmani Agent Skills (`https://github.com/addyosmani/agent-skills`)
- **Purpose**: Senior engineering lifecycle workflows (TDD, epistemic guardrails, doubt-driven development, debugging, and code review) applicable to any language.
- **Check / Reuse / Update**:
  ```bash
  npx skills add addyosmani/agent-skills
  # Or inside Claude Code:
  # /plugin marketplace add addyosmani/agent-skills
  ```

#### B. Humanizer (`https://github.com/blader/humanizer`)
- **Purpose**: Strips AI writing clichés and robotic phrasing from all `.agents/docs/` plans, relatories, commit messages, and READMEs.
- **Check / Reuse / Update**:
  ```bash
  npx skills add blader/humanizer --global
  # Or as an MCP server:
  # claude mcp add humanizer -- uvx humanizer-mcp
  ```

---

## Tier 2: Conditional Mandatory Setup (Triggered by Project Requirements)

### 8. Strix (`https://github.com/usestrix/strix`) — **MANDATORY for Security / Sensitive Data Apps**
- **Trigger Condition**: **ANY** application involving authentication, payments, user PII, cryptography, external APIs, or data that needs to be secured.
- **Purpose**: Autonomous multi-agent AI security and penetration testing tool that maps attack surfaces and validates vulnerabilities with real PoCs.
- **Mandatory Agent Rule**:
  - Store all Strix audit reports and remediation plans in [`.agents/docs/security/`](./docs/security/README.md).
- **Check / Reuse / Update**:
  ```bash
  which strix && strix --version
  # Official installer (requires Docker + LLM API key configured)
  curl -sSL https://strix.ai/install | bash
  ```

---

## Tier 3: Project-Specific Skills, Plugins & MCPs (Select During Onboarding)

Do **not** install all of Tier 3 blindly. During the onboarding questionnaire (see [`ONBOARDING.md`](./ONBOARDING.md)), ask the user which of these apply to the new project, or recommend them based on the project's tech stack.

### Category A: Frontend, UI/UX, Design & Browser Automation

| Tool / Skill | Source | When to Recommend | Installation & Update Command |
| :--- | :--- | :--- | :--- |
| **Playwright MCP** | [`https://github.com/microsoft/playwright-mcp`](https://github.com/microsoft/playwright-mcp) | Any web frontend or full-stack app requiring browser inspection, E2E testing, or visual verification. | `claude mcp add playwright npx @playwright/mcp@latest` (or add `npx @playwright/mcp@latest` to `.mcp.json`). |
| **Impeccable** | [`https://github.com/pbakaus/impeccable`](https://github.com/pbakaus/impeccable) | Frontend/UI projects needing high-craft typography, contrast, hierarchy, and `DESIGN.md` / `PRODUCT.md` steering to avoid "AI slop". | `npx impeccable@latest install` or `npx skills add pbakaus/impeccable`. |
| **Taste-Skill** | [`https://github.com/Leonxlnx/taste-skill`](https://github.com/Leonxlnx/taste-skill) | Landing pages, modern web UIs, and design-heavy frontends needing art direction checklists and visual taste. | `npx skills add Leonxlnx/taste-skill --skill "design-taste-frontend"`. |
| **Emil Kowalski Skills** | [`https://github.com/emilkowalski/skills`](https://github.com/emilkowalski/skills) | Interactive web/mobile apps requiring fluid animations, spring physics, and Apple-grade micro-interactions. | `npx skills add emilkowalski/skills` (or `--skill emil-design-eng`). |

### Category B: Specialized Architecture & Live Web Research

| Tool / Skill | Source | When to Recommend | Installation & Update Command |
| :--- | :--- | :--- | :--- |
| **Elephant-Goldfish Model (EGM)** | [`https://github.com/google/elephant-goldfish-model`](https://github.com/google/elephant-goldfish-model) | Complex architectures needing spec-driven development: **Elephant** (deep context spec author) + **Goldfish** (stateless fresh-eyes spec reviewer). | Clone or pull `https://github.com/google/elephant-goldfish-model.git` into `.agents/skills/elephant-goldfish-model` and follow its plugin/skill registration in `README.md`. |
| **Agent-Reach** | [`https://github.com/Panniantong/Agent-Reach`](https://github.com/Panniantong/Agent-Reach) | Projects needing live social/web research across GitHub, Reddit, X/Twitter, YouTube, etc. without paid API keys. | `npx skills add Panniantong/Agent-Reach@agent-reach`. |

---

## Quick Verification & Update Audit Script

Agents can run the following non-destructive diagnostic commands during onboarding to check what is already installed on the machine before prompting or installing:

```bash
echo "=== Checking Core CLI Tools ==="
for cmd in uv npx git gt graphify strix headroom; do
  if command -v "$cmd" >/dev/null 2>&1; then
    echo "[INSTALLED] $cmd -> $(command -v "$cmd")"
  else
    echo "[MISSING]   $cmd"
  fi
done

echo "=== Checking Local/Global Skills Directories ==="
ls -1 "$HOME/.claude/skills" 2>/dev/null || echo "No ~/.claude/skills directory yet"
ls -1 ".agents/skills" 2>/dev/null || echo "No .agents/skills directory yet"
```
