#!/usr/bin/env bash
# MBS Runner — one-command setup. Turns this Mac into a free Claude Code lane for the MBS AI router: installs Claude
# Code (if missing), installs the MBS Runner menubar app, registers this Mac, and launches it. Then it auto-updates and
# auto-connects forever. Two one-time human steps remain (sign into Claude Code; owner approves) — printed at the end.
#
#   curl -fsSL https://github.com/mobilebytesensei/mbs-runner-releases/releases/latest/download/install.sh | bash
#
set -euo pipefail
REPO="mobilebytesensei/mbs-runner-releases"
APP="/Applications/MBS Runner.app"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT

say()  { printf "\n\033[1m▸ %s\033[0m\n" "$1"; }
ok()   { printf "  \033[32m✓\033[0m %s\n" "$1"; }
warn() { printf "  \033[33m⚠\033[0m %s\n" "$1"; }

[ "$(uname)" = "Darwin" ] || { echo "macOS only — this lane runs the Claude Code CLI (a macOS/Linux desktop tool)." >&2; exit 1; }
printf "\n╭───────────────────────────────────────────────────────────╮\n"
printf   "│  MBS Runner setup — this Mac becomes a Claude Code lane    │\n"
printf   "╰───────────────────────────────────────────────────────────╯\n"

# 1) Claude Code CLI — the lane answers requests with YOUR signed-in Claude subscription via `claude -p`.
say "Claude Code CLI"
if command -v claude >/dev/null 2>&1; then
  ok "already installed"
else
  warn "not found — installing the official build (no Node needed)…"
  curl -fsSL https://claude.ai/install.sh | bash || warn "auto-install failed"
  export PATH="$HOME/.local/bin:$PATH"
  if command -v claude >/dev/null 2>&1; then ok "installed"
  else warn "couldn't auto-install — do it once from https://code.claude.com/docs/en/setup , then re-run this."; fi
fi
# signed-in? (can't auto-login — Claude sign-in is interactive; we just report)
if [ -f "$HOME/.claude.json" ] && grep -q '"oauthAccount"' "$HOME/.claude.json" 2>/dev/null; then ok "signed in"
else warn "not signed in yet — step 1 below (one time)"; fi

# 2) MBS Runner app
say "MBS Runner app"
curl -fsSL "https://github.com/${REPO}/releases/latest/download/MBS-Runner.zip" -o "$TMP/app.zip"
if [ -d "$APP" ]; then osascript -e 'quit app "MBS Runner"' 2>/dev/null || true; sleep 1; rm -rf "$APP"; fi
ditto -x -k "$TMP/app.zip" /Applications/
xattr -dr com.apple.quarantine "$APP" 2>/dev/null || true   # ad-hoc signed; clear quarantine so it opens cleanly
ok "installed to /Applications"

# 3) register this Mac (pending owner approval) + launch into the menubar
say "Registering this Mac with the router"
if "$APP/Contents/MacOS/MBSRunner" --register --name "$(scutil --get ComputerName 2>/dev/null || hostname)" >/dev/null 2>&1
then ok "registered — pending owner approval"
else warn "will register when you open the app and click Register"; fi
open "$APP"; ok "launched — look for the MBS icon in the menubar"

cat <<'MSG'

╭───────────────────────────────────────────────────────────╮
│  ✅ Setup done. Two one-time steps to go live:              │
╰───────────────────────────────────────────────────────────╯

  1) Sign into Claude Code (if the check above said "not signed in"):
       run:  claude     then type:  /login
     — or open the Runner (menubar) → Terminal tab → Sign in button.
     Use a Claude subscription account — that's the account the lane serves with.

  2) Ask the owner to APPROVE this Mac in the MBS console.
     The instant they approve, this lane goes live, joins the pool, and
     auto-updates forever. No keys, no config to touch.

  Keep the Mac awake + online while it serves (power + network).
  Full guide: https://github.com/mobilebytesensei/mbs-runner-releases/releases/latest/download/ONBOARDING.md
MSG
