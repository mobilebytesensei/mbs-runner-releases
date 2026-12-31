# MBS Runner

Turn your Mac into a free **Claude Code lane** for the MBS AI router. The MBS Runner is a tiny menubar app that serves AI requests for the team's apps using **your own Claude subscription** — in the background, for free. It serves only while it's running, carries no keys, and does nothing until an owner approves your Mac.

---

## Install — one command

Paste into any terminal (Terminal.app, or the shell in Claude Code / Cursor / VS Code):

```bash
curl -fsSL https://github.com/mobilebytesensei/mbs-runner-releases/releases/latest/download/install.sh | bash
```

**Or clone this repo and let Claude Code set it up for you** — open this folder in Claude Code and it will run the installer and walk you through the rest (see [`CLAUDE.md`](CLAUDE.md)):

```bash
git clone https://github.com/mobilebytesensei/mbs-runner-releases.git
cd mbs-runner-releases
bash install.sh      # or just open this folder in Claude Code
```

The installer automatically: installs **Claude Code** if missing → installs the **MBS Runner** app to `/Applications` → **registers** your Mac → launches it into the menubar (auto-updates forever after).

---

## Finish — two one-time steps

1. **Sign into Claude Code** (a Claude subscription account): run `claude` then `/login`, or use the Runner's menubar → Terminal tab → Sign in.
2. **Ask the owner to approve your Mac** in the MBS console. The instant they approve, your lane goes live and joins the pool.

Full walkthrough, verification, and troubleshooting: **[ONBOARDING.md](ONBOARDING.md)**.

---

## Requirements

- macOS on **Apple Silicon** (M1 or newer). *(Intel build on request.)*
- A **Claude subscription** (Pro / Max / Team) signed into Claude Code.
- Power + network while serving — closing the lid just pauses the lane; it reconnects on its own.

## Uninstall

Quit from the menubar, then `rm -rf "/Applications/MBS Runner.app"`, and ask the owner to revoke your device. Your Claude Code sign-in is untouched.
