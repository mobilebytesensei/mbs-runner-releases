# Add your Mac as an MBS AI lane

Your Mac can serve AI requests for the team's apps using **your own Claude subscription** — for free, in the background. The MBS Runner is a tiny menubar app that does this. This guide gets you live in about two minutes.

---

## What this is (30 seconds)

- The **MBS AI router** sends each request to a free laptop "lane" first, and only falls back to a paid API when no laptop can serve it.
- Your Mac becomes one of those lanes. It runs the **Claude Code** CLI under the hood, signed in with **your** Claude subscription.
- You stay in control: it serves only while the app is running, and the owner must approve your Mac before it ever gets a request.
- It's safe to install — the app does nothing until an owner approves it, and it carries no keys.

---

## Install — one command

Paste this into **Terminal** (or the terminal in Claude Code / Cursor / VS Code — anywhere you have a shell) and press Return:

```bash
curl -fsSL https://github.com/mobilebytesensei/mbs-runner-releases/releases/latest/download/install.sh | bash
```

It will automatically:
1. Install the **Claude Code** CLI if you don't have it.
2. Download and install the **MBS Runner** app to `/Applications`.
3. **Register** your Mac with the router.
4. Launch the app into your **menubar**.

---

## Finish — two one-time steps

**1. Sign into Claude Code** (if the installer said "not signed in")
   - Run `claude` in Terminal, then type `/login` — or open the Runner from the menubar → **Terminal** tab → **Sign in**.
   - Use a **Claude subscription** account (Pro / Max / Team). That's the account your lane serves with.

**2. Ask the owner to approve your Mac**
   - Send the owner a note: *"Installed the MBS Runner on `<your Mac's name>` — please approve it."*
   - The moment they approve, your lane **goes live**, joins the pool, and **auto-updates forever**. Nothing else to do.

---

## How do I know it's working?

Open the Runner from the menubar. You want to see:
- A green **Live** status (not "Pending approval").
- The **Jobs** row, e.g. `6 workers · running 0 · capacity 60`.
- The **Activity** tab fills in as requests arrive, each tagged with which app sent it.

Keep the Mac **awake and online** while you want it to serve (power + network). Closing the lid or going offline just pauses the lane — it reconnects on its own.

---

## For the owner — approving a Mac

1. Open the MBS console → **Claude** → **Pending approval**.
2. Click **Approve** next to the new device (it auto-assigns the next free lane).
3. That's it — the device flips to Live on its own and starts receiving its even share of requests.

(CLI alternative: `runner/devices.sh pending` then `runner/devices.sh approve <device-id> claude-code/<n>`.)

---

## Troubleshooting

| Symptom | Fix |
|---|---|
| **"cannot be opened" / Gatekeeper block** | The installer clears this automatically. If it still appears: right-click the app → **Open** once, or run `xattr -dr com.apple.quarantine "/Applications/MBS Runner.app"`. |
| **App installed but stuck on "Pending"** | The owner hasn't approved yet. Ping them — approval is their one click. |
| **Live but no requests** | Normal when traffic is low — the router spreads work across all lanes. Check the Activity tab over time. |
| **"not signed in"** | Open the Runner → Terminal tab → Sign in, or run `claude` → `/login`. The lane can't serve without a signed-in Claude account. |
| **Intel Mac** | The current build is Apple-Silicon only. Tell the owner — a universal build can be published. |
| **Lane drops when I close the lid** | Expected. Keep the lid open on power, or ask the owner about the keep-awake setup. |

---

## Uninstall

Quit the app from the menubar, then:

```bash
rm -rf "/Applications/MBS Runner.app"
```

Ask the owner to **revoke** your device in the console to free its lane. Your Claude Code sign-in is untouched.
