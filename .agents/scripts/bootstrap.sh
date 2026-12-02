#!/usr/bin/env bash
# =============================================================================
# .agents/scripts/bootstrap.sh
# Audits, reuses, updates, and installs Tier 1 Core Agent Tools & Graphify Hooks
# Usage:
#   bash .agents/scripts/bootstrap.sh --check   (Audit only, no changes)
#   bash .agents/scripts/bootstrap.sh --sync    (Install missing & update existing)
# =============================================================================
set -euo pipefail

MODE="${1:---check}"

info()  { printf "\033[1;34m[INFO]\033[0m  %s\n" "$*"; }
ok()    { printf "\033[1;32m[OK]\033[0m    %s\n" "$*"; }
warn()  { printf "\033[1;33m[WARN]\033[0m  %s\n" "$*"; }

info "Running Agent Tooling Bootstrap (${MODE})..."

# 1. Check / Install Graphify (uv tool package: graphifyy, CLI: graphify)
if command -v graphify >/dev/null 2>&1; then
  ok "graphify is installed: $(command -v graphify)"
  if [[ "$MODE" == "--sync" ]] && command -v uv >/dev/null 2>&1; then
    info "Checking for graphifyy updates via uv..."
    uv tool upgrade graphifyy || true
  fi
else
  warn "graphify is NOT installed."
  if [[ "$MODE" == "--sync" ]]; then
    info "Installing graphifyy via uv..."
    uv tool install "graphifyy[all]"
  fi
fi

# Wire Graphify Git Hook if inside a git repository
if [[ -d ".git" ]] && command -v graphify >/dev/null 2>&1 && [[ "$MODE" == "--sync" ]]; then
  info "Registering graphify skill & git hooks..."
  graphify install || true
  graphify hook install || true
  # Ensure pre-commit hook also refreshes graph before commits
  PRE_COMMIT=".git/hooks/pre-commit"
  if [[ ! -f "$PRE_COMMIT" ]] || ! grep -q "graphify" "$PRE_COMMIT" 2>/dev/null; then
    info "Adding graphify pre-commit hook..."
    cat << 'EOF' >> "$PRE_COMMIT"
#!/usr/bin/env bash
if command -v graphify >/dev/null 2>&1; then
  graphify update 2>/dev/null || graphify build 2>/dev/null || true
fi
EOF
    chmod +x "$PRE_COMMIT"
  fi
fi

# 2. Check / Install Headroom (MCP context compressor)
if command -v headroom >/dev/null 2>&1; then
  ok "headroom is installed: $(command -v headroom)"
  if [[ "$MODE" == "--sync" ]] && command -v uv >/dev/null 2>&1; then
    info "Checking for headroom-ai updates via uv..."
    uv tool upgrade headroom-ai || true
  fi
else
  warn "headroom is NOT installed."
  if [[ "$MODE" == "--sync" ]]; then
    info "Installing headroom-ai via uv..."
    uv tool install "headroom-ai[all]"
    headroom mcp install || true
  fi
fi

# 3. Check / Install Graphite CLI (gt)
if command -v gt >/dev/null 2>&1; then
  ok "graphite (gt) is installed: $(command -v gt)"
else
  warn "graphite (gt) is NOT installed."
  if [[ "$MODE" == "--sync" ]] && command -v npm >/dev/null 2>&1; then
    info "Installing @withgraphite/graphite-cli..."
    npm install -g @withgraphite/graphite-cli@stable
  fi
fi

# 4. Check / Update pdf2md-skill
PDF2MD_DIR="${HOME}/.claude/skills/pdf2md-skill"
if [[ -d "${PDF2MD_DIR}/.git" ]]; then
  ok "pdf2md-skill is installed at ${PDF2MD_DIR}"
  if [[ "$MODE" == "--sync" ]]; then
    info "Pulling latest updates for pdf2md-skill..."
    git -C "$PDF2MD_DIR" pull --ff-only || true
  fi
else
  warn "pdf2md-skill is NOT installed in ${PDF2MD_DIR}."
  if [[ "$MODE" == "--sync" ]]; then
    mkdir -p "${HOME}/.claude/skills"
    git clone https://github.com/yuhaoliu7456/pdf2md-skill.git "$PDF2MD_DIR"
  fi
fi

# 5. Check / Sync Tier 1 Agent Skills via npx skills
if [[ "$MODE" == "--sync" ]] && command -v npx >/dev/null 2>&1; then
  info "Syncing Tier 1 skills (ponytail, superpowers, ecc, addyosmani/agent-skills, humanizer)..."
  npx -y skills add DietrichGebert/ponytail --skill ponytail || true
  npx -y skills add obra/superpowers --skill superpowers || true
  npx -y skills add affaan-m/everything-claude-code --skill ecc || true
  npx -y skills add addyosmani/agent-skills || true
  npx -y skills add blader/humanizer --global || true
fi

# 6. Check Strix (Conditional Tier 2)
if command -v strix >/dev/null 2>&1; then
  ok "strix (Tier 2 Security) is installed: $(command -v strix)"
else
  info "strix (Tier 2 Security) is not installed yet (install via 'curl -sSL https://strix.ai/install | bash' when project requires security)."
fi

info "Bootstrap check complete."
