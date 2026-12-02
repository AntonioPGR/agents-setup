# Project Documentation Workspace (`.agents/docs`)

This directory is the structured workspace for AI coding agents (Claude Code, Cursor, Antigravity, Codex, etc.) to write and maintain project documentation, reports, working plans, architecture notes, and converted documents.

## Directory Structure

All agent-generated `.md` files MUST be organized into their respective subdirectories rather than dumped at the root:

- [`plans/`](./plans/README.md) — **Plans of Working**: Implementation plans, step-by-step feature roadmaps, task checklists, and spec documents (including Elephant-Goldfish Model specs).
- [`relatories/`](./relatories/README.md) — **Relatories & Reports**: Investigation reports, debugging post-mortems, code audits, performance benchmarks, and progress summaries.
- [`architecture/`](./architecture/README.md) — **Architecture & Decisions**: Architecture Decision Records (ADRs), system diagrams, data flow notes, and knowledge graph summaries.
- [`security/`](./security/README.md) — **Security & Strix Audits**: Threat models, vulnerability assessments, and Strix autonomous penetration test reports.
- [`converted-pdfs/`](./converted-pdfs/README.md) — **Converted PDFs**: Markdown outputs converted via `pdf2md-skill`. **Agents must never read `.pdf` files directly**; always convert them into this folder first and read the resulting `.md`.

## Naming Conventions for Agent Documents

Use descriptive `YYYY-MM-DD-kebab-case-title.md` filenames so chronological context is preserved:
- Example plan: `plans/2026-11-29-auth-middleware-refactor.md`
- Example relatory: `relatories/2026-11-29-database-latency-investigation.md`
- Example security report: `security/2026-11-29-strix-api-pentest.md`
