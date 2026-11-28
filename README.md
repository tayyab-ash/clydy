# Clydy

Clydy is a little mascot that lives on your MacBook Touch Bar and shows what Claude Code is doing — at a glance, without switching windows.

## Requirements

- **A MacBook Pro with a Touch Bar** (the 2016–2020 models). Macs without a Touch Bar have nothing for Clydy to draw on.
- **Xcode Command Line Tools** — provides `swiftc` to build the app. Install with `xcode-select --install`.
- **[Claude Code](https://claude.com/claude-code)** — Clydy reacts to Claude Code's activity via its hooks.

## What it shows

#### Ready
<img width="1085" height="30" alt="Touch Bar Shot 2026-11-20 at 5 11 59 PM" src="https://github.com/user-attachments/assets/058f16f5-76c1-4f45-9292-b77e7c42cda8" />

#### Building
<img width="1085" height="30" alt="Touch Bar Shot 2026-11-20 at 5 12 16 PM" src="https://github.com/user-attachments/assets/f3cc5c26-6fd3-4e77-859f-e0691de239e5" />

#### Needs you
<img width="1085" height="30" alt="Touch Bar Shot 2026-11-20 at 5 14 10 PM" src="https://github.com/user-attachments/assets/0b59dc49-53f1-4e6f-96f6-c5e7075de15d" />

#### Done
<img width="1085" height="30" alt="Touch Bar Shot 2026-11-20 at 5 12 22 PM" src="https://github.com/user-attachments/assets/a2861c89-4eed-4410-bb4d-6cda91e292b5" /><img width="1085" height="30" alt="Touch Bar Shot 2026-11-20 at 5 12 19 PM" src="https://github.com/user-attachments/assets/7c75d239-2dea-45ea-bd3e-bbdf167442d4" />

## Tap and hold

- **Tap** the mascot to jump back to your Claude session.
- **Hold** the mascot to see more: the model, how much context is used, and your usage limits.

<img width="1085" height="30" alt="Touch Bar Shot 2026-11-20 at 5 14 20 PM" src="https://github.com/user-attachments/assets/3831dce5-7ea0-47c0-8e76-859f89dd1ff4" />

## Follows you between apps

- **In Claude** (the app, or the terminal / editor running Claude Code) → the full bar is shown, like an app's own Touch Bar.
- **In any other app** → Clydy steps back to just a small icon in the control strip (on the right), so it never covers the Touch Bar controls you're using. **Tap the icon** to peek at the full bar for a few seconds; the **✕** on the left tucks it away again.

## Notifications

When a session needs you (a permission prompt), the mascot taps you with a little Touch Bar
haptic and shows a notification so you catch it even when you're looking away. Toggle it from
the menu bar icon → **Notify when Claude needs you**.

## When nothing's happening

After a couple of quiet minutes the mascot dozes off — eyes shut, slow breaths, little
drifting `z`s — and perks back up the moment Claude starts working again. While idle it also
animates at a lower frame rate to go easy on your battery.

## Install

Get the code and go into the folder:
```bash
git clone https://github.com/tayyab-ash/clydy.git
```
```bash
cd clydy
```

Run the installer. It builds the app, sets up the Claude Code hooks, and starts it:
```bash
./install.sh
```

To have it start on its own every time you log in, run this once instead:
```bash
./install.sh --login
```

> Clydy runs **from this project folder** (it isn't copied to `/Applications`). Keep the folder where it is — if you move or delete it, the app and the login-start break. The installer only builds the app and wires up the Claude Code hooks; it doesn't move the binary anywhere.

## Everyday use

You only need to install once. After that:

- **Start it** (for example after restarting your Mac): `open "build/Clydy.app"`
- **After changing the code:** `./build.sh`, then quit Clydy from its menu bar icon and open it again
- **Preview an animation:** menu bar icon → Preview animation
- **Stop it:** menu bar icon → Quit Clydy

<img width="307" height="233" alt="image" src="https://github.com/user-attachments/assets/55aa0922-937b-41c1-bb30-450b2f58749b" />

## Uninstall
```bash
./install.sh --uninstall
```
