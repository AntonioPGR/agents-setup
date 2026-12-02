# Plans of Working (`plans/`)

Store all implementation plans, feature specs, refactoring roadmaps, and execution checklists here.

## Mandatory Plan -> Approve -> Re-Read Workflow
1. **Write Plan First**: Before touching code, create `YYYY-MM-DD-<topic>.md` in this directory.
2. **Ask for Permission to Start**: Present the plan to the user and wait for explicit approval to start.
3. **Re-Read Plan After Approval**: The user may edit the `.md` plan file directly before approving. Immediately after receiving permission to start, **re-read the plan file from disk** to check for any user modifications and execute strictly according to the updated file.

## Template Structure
When creating a new plan (`YYYY-MM-DD-<topic>.md`), include:
1. **Objective & Scope**: What we are building/changing and what is explicitly out of scope (YAGNI).
2. **Graph & Architecture Context**: Key nodes/edges identified from `graph.json` / `GRAPH_REPORT.md`.
3. **Execution Steps**: Ordered, verifiable tasks (`- [ ] Step...`).
4. **Verification Criteria**: Tests, type checks, or behavioral checks required before completion.
