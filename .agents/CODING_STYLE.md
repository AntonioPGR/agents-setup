# Coding Style & Formatter Configuration Guide

Whenever you initialize or onboard a project in ANY language, you MUST read [`.agents/coding-style.json`](./coding-style.json) and configure the project's formatter, linter, and type-checker to enforce these exact patterns.

## 1. Core Formatting & Syntax Rules

| Rule | Value | Implementation Detail |
| :--- | :--- | :--- |
| **Indentation** | **2 spaces** | Never use tabs (except Makefiles). Apply `2 spaces` across all languages (JS/TS, Python, Rust, C/C++, HTML/CSS, JSON, YAML). |
| **Line Length** | **No hard limit (`off` / `320`)** | Do **not** wrap lines at 80/100/120 chars. Let the IDE auto-wrap. If a formatter requires an integer (e.g., Prettier, Biome, Ruff, Rustfmt), set `printWidth` / `lineWidth` / `line-length` / `max_width` to **`320`** (or `ColumnLimit: 0` in clang-format) and disable line-length lint errors (e.g., ignore `E501`). |
| **Semicolons** | **Always** | In languages where semicolons are optional (JS/TS), configure the formatter to **always** insert semicolons (`"semi": true` / `"semicolons": "always"`). |
| **Braces** | **Same-line (K&R)** | Opening brace on the same line as the declaration or control statement (`if (...) {`, `function foo() {`). |
| **Imports** | **Auto-grouped & sorted** | Automatically organize imports into 3 groups separated by a blank line: `1. Standard Library` -> `2. Third-Party Packages` -> `3. Local Project Modules`. |

## 2. Paradigm, Structure & Code Quality Rules

1. **Strict Static Typing Everywhere**:
   - **TypeScript**: Enable `"strict": true`, `"noImplicitAny": true`, `"strictNullChecks": true`, `"noUncheckedIndexedAccess": true`. Avoid `any` (use `unknown` + type narrowing or generics).
   - **Python**: Require type hints on all function signatures and class attributes. Configure `pyright` or `mypy --strict`.
   - **Compiled Languages (Rust/Go/C++)**: Enable strict compiler warnings and clippy/linter checks.
2. **Functional & Immutable Style Preferred**:
   - Default to `const`, `readonly`, `final`, or immutable bindings. Mutate state only when necessary for performance or clarity.
   - Prefer pure functions and declarative array/collection pipelines (`map`, `filter`, `reduce`) over imperative mutation loops.
3. **Early Returns & Guard Clauses**:
   - Validate preconditions and edge cases at the top of functions and return early.
   - Never write deep `if / else` pyramids. Keep indentation nesting depth <= 2 wherever possible.
4. **Minimal Comments (Self-Documenting Code)**:
   - Write clear variable, function, and type names so the code explains *what* it does.
   - Only write comments to explain **why** a non-obvious decision, workaround, or invariant exists. Do not add boilerplate comments or redundant docstrings that merely repeat the function name and types.
5. **Naming Conventions**:
   - `camelCase` for variables and functions, `PascalCase` for types/classes/interfaces/components, `UPPER_SNAKE_CASE` for constants (with idiomatic `snake_case` for variables/functions in Python and Rust).

---

## 3. Ready-to-Use Formatter Config Snippets

When setting up a project, generate the corresponding config file from the templates below:

### JavaScript / TypeScript (`biome.json` or `.prettierrc`)
**Biome (`biome.json`)**:
```json
{
  "$schema": "https://biomejs.dev/schemas/1.9.4/schema.json",
  "organizeImports": { "enabled": true },
  "formatter": {
    "enabled": true,
    "indentStyle": "space",
    "indentWidth": 2,
    "lineWidth": 320
  },
  "javascript": {
    "formatter": {
      "semicolons": "always"
    }
  }
}
```

**Prettier (`.prettierrc.json`)**:
```json
{
  "tabWidth": 2,
  "useTabs": false,
  "semi": true,
  "printWidth": 320,
  "plugins": ["@trivago/prettier-plugin-sort-imports"],
  "importOrder": ["^node:", "<THIRD_PARTY_MODULES>", "^[./]"],
  "importOrderSeparation": true,
  "importOrderSortSpecifiers": true
}
```

### Python (`pyproject.toml` for Ruff & Pyright)
```toml
[tool.ruff]
indent-width = 2
line-length = 320

[tool.ruff.lint]
select = ["E", "F", "I", "UP", "B", "SIM", "RET"]
ignore = ["E501"]

[tool.ruff.lint.isort]
combine-as-imports = true
lines-between-types = 1

[tool.pyright]
typeCheckingMode = "strict"
```

### Rust (`rustfmt.toml`)
```toml
hard_tabs = false
tab_spaces = 2
max_width = 320
brace_style = "SameLineWhere"
reorder_imports = true
group_imports = "StdExternalCrate"
```

### C / C++ (`.clang-format`)
```yaml
BasedOnStyle: Google
IndentWidth: 2
UseTab: Never
ColumnLimit: 0
BreakBeforeBraces: Attach
SortIncludes: CaseSensitive
```
