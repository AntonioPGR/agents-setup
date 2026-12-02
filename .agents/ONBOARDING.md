# New Project Onboarding Protocol

> [!IMPORTANT]
> **WHEN TO RUN THIS PROTOCOL**
> Whenever you (the AI agent) start a session in a repository where `.agents/project-config.json` has `"initialized": false` (or when the user asks you to initialize/setup the project template), you **MUST** execute this onboarding workflow **before** writing application code.

---

## Step 1: Inspect the Workspace & Existing Machine Installations

Before asking the user questions, perform a fast, silent check of the environment:
1. **Detect existing project files**: Check if `package.json`, `pyproject.toml`, `Cargo.toml`, `go.mod`, etc. already exist in the repository root.
2. **Audit existing global tools & skills**: Check which tools from [`TOOLING_ROADMAP.md`](./TOOLING_ROADMAP.md) are already installed on the machine (`graphify`, `gt`, `strix`, `headroom`, `~/.claude/skills/*`, `.agents/skills/*`) and whether any of them have upstream updates available.

---

## Step 2: Ask the User the Onboarding Questionnaire

Ask the user the following questions (using interactive question tools if available, or a concise numbered prompt) to tailor the setup to this specific project:

### Question 1: Project Scope & Tech Stack
- **What is the name and primary goal of this project, and what language(s) / framework(s) will it use?** *(If you already detected files like `package.json` or `pyproject.toml`, confirm the detected stack with the user).*

### Question 2: Security & Sensitive Data (Strix Trigger)
- **Does this project handle authentication, user PII, payments, external APIs, or sensitive data that needs security testing?**
  - *If YES*: Mark [`usestrix/strix`](https://github.com/usestrix/strix) as **REQUIRED**, verify/install it, and prepare `.agents/docs/security/`.

### Question 3: Frontend & UI Design Skills
- **Does this project include a web/mobile user interface? If so, which UI/UX and browser tools should we enable?**
  - [ ] **Playwright MCP** (`microsoft/playwright-mcp`) — Browser automation, live DOM inspection, E2E testing
  - [ ] **Impeccable** (`pbakaus/impeccable`) — Design vocabulary, typography/hierarchy steering, `DESIGN.md` & `PRODUCT.md`
  - [ ] **Taste-Skill** (`Leonxlnx/taste-skill`) — High-craft frontend aesthetic taste & art direction checklists
  - [ ] **Emil Kowalski Skills** (`emilkowalski/skills`) — Fluid animations, spring physics, and Apple-grade interaction craft

### Question 4: Specialized Architecture & Web Research Add-ons
*(Note: Token savers like **Ponytail** and **Headroom**, plus universal quality skills like **Addy Osmani Agent Skills** and **Humanizer**, are already enabled by default in Tier 1 for every project!)*
- **Which specialized architecture or live web-research skills do you want active for this project?**
  - [ ] **Elephant-Goldfish Model** (`google/elephant-goldfish-model`) — Dual-role spec authoring (Elephant) + stateless fresh-eyes review (Goldfish) for complex architectures
  - [ ] **Agent-Reach** (`Panniantong/Agent-Reach`) — Zero-API-key research across X/Twitter, Reddit, YouTube, GitHub

---

## Step 3: Execute the Automated Setup

Once the user answers the questions, carry out these actions in order:

1. **Configure the Language Formatter & Linter**:
   - Read [`.agents/coding-style.json`](./coding-style.json) and [`.agents/CODING_STYLE.md`](./CODING_STYLE.md).
   - Generate or update the formatter/linter config for the project's language(s) (e.g., `biome.json` / `.prettierrc.json` + `tsconfig.json` for TS/JS; `pyproject.toml` with Ruff + Pyright for Python; `rustfmt.toml` for Rust; `.clang-format` for C/C++).
   - Enforce: **2 spaces indentation**, **no hard line-length wrap (`320` / `off`)**, **always semicolons**, **same-line K&R braces**, **auto-sorted/grouped imports**, and **strict static typing**.
2. **Verify, Reuse & Update Tier 1 Core Tools**:
   - Follow [`TOOLING_ROADMAP.md`](./TOOLING_ROADMAP.md) to verify/install **Graphify**, **pdf2md-skill**, **Context7**, **Graphite (`gt`)**, **claude-code-setup**, **superpowers**, and **ECC**.
   - **Check for updates** on any reused tool/skill before running it.
   - Run `graphify install` and `graphify hook install` (and ensure the **pre-commit hook** updates the knowledge graph before commits), then build the initial graph (`graphify build` / `graphify update`) so `graph.json` and `GRAPH_REPORT.md` exist.
3. **Install Selected Tier 2 (Strix) & Tier 3 Optional Tools**:
   - Install/verify **Strix** if security/data protection was selected.
   - Install/verify each optional skill or MCP server the user chose in Questions 3 & 4.
4. **Update Project Configuration & Initial Plan**:
   - Update [`.agents/project-config.json`](./project-config.json) with `"initialized": true` and the chosen stack and tools.
   - Create an initial onboarding summary or working plan inside [`.agents/docs/plans/`](./docs/plans/README.md).
