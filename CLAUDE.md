# CLAUDE.md — set up this Mac as an MBS AI lane

This repository turns the user's Mac into a **Claude Code lane** for the MBS AI router. When a team member clones this repo and opens Claude Code here, your job is to set it up end-to-end and clearly surface the steps that need the human. Be friendly and brief — this person may not be technical.

## Do this, in order

1. **Confirm the platform.** Run `uname`. If it is not `Darwin`, tell the user this only works on macOS and stop.
2. **Run the installer:** `bash install.sh` (it's in this repo root). It installs Claude Code if missing, installs the MBS Runner app to `/Applications`, registers this Mac with the router, and launches it into the menubar. Show the user its output.
3. **Check Claude Code sign-in:** look for `"oauthAccount"` in `~/.claude.json` (e.g. `grep -q '"oauthAccount"' ~/.claude.json`). If it's missing, tell the user to sign in — run `claude` then type `/login`, or open the Runner from the menubar → **Terminal** tab → **Sign in** — using a **Claude subscription** account. This is the account the lane serves with; you cannot do the sign-in for them.
4. **Name the final human step:** tell the user the last step is to **ask the owner to approve this Mac** in the MBS console. The moment it's approved, the lane goes live, joins the pool, and auto-updates forever.
5. **(Optional) More engines:** the Runner can serve other AI CLIs too — e.g. **OpenAI Codex** (`codex login`, a ChatGPT subscription). The dashboard's **Engines** panel shows each engine's state; the user signs into whichever they want this Mac to serve, and the owner approves it for that engine's lane. Claude Code is enough to start.

## Rules

- Do **not** ask the user for any API key, password, or token — the lane needs none. The only credential is their own interactive Claude Code sign-in, which they perform themselves.
- Do **not** attempt to approve the device — approval is the owner's action in the MBS console.
- Do **not** over-engineer: run the installer, confirm sign-in, name the approval step. The full reference is `ONBOARDING.md`.
- If the installer reports an **Intel Mac** (not Apple Silicon), tell the user to ask the owner for a universal build — the current build is Apple-Silicon only.

## What "done" looks like

The MBS Runner is in the menubar. After the owner approves, its status shows **Live** with a Jobs row like `6 workers · running 0 · capacity 60`, and the **Activity** tab fills in as requests arrive. Remind the user to keep the Mac awake and online while they want it to serve.
