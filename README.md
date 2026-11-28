# Clydy

Clydy is a little mascot that lives on your MacBook Touch Bar and shows what Claude Code is doing — at a glance, without switching windows.

## Requirements

- **A MacBook Pro with a Touch Bar** (the 2016–2020 models). Macs without a Touch Bar have nothing for Clydy to draw on.
- **Xcode Command Line Tools** — provides `swiftc` to build the app. Install with `xcode-select --install`.
- **[Claude Code](https://claude.com/claude-code)** — Clydy reacts to Claude Code's activity via its hooks.

## What it shows

#### Ready
<img width="1004" height="30" alt="Touch Bar Shot 2026-11-28 at 8 52 08 PM" src="https://github.com/user-attachments/assets/946397c2-c466-478a-accf-7471d80bd7d6" />

#### Building
<img width="1004" height="30" alt="Touch Bar Shot 2026-11-28 at 8 51 47 PM" src="https://github.com/user-attachments/assets/7ee7a7d5-3d4c-4914-9a89-cc7b677bba4d" />

#### Needs you
<img width="1004" height="30" alt="Touch Bar Shot 2026-11-28 at 8 51 30 PM" src="https://github.com/user-attachments/assets/bbe64a54-73d6-45f9-8c3d-14467e436373" />


#### Done
<img width="1004" height="30" alt="Touch Bar Shot 2026-11-28 at 8 50 27 PM" src="https://github.com/user-attachments/assets/c93f195d-298c-4313-9cc4-eb224c2ab904" />
<img width="1004" height="30" alt="Touch Bar Shot 2026-11-28 at 8 50 30 PM" src="https://github.com/user-attachments/assets/33077488-6dbc-47ec-8a92-9f898304fb3f" />

#### Sleeping
<img width="1004" height="30" alt="Touch Bar Shot 2026-11-28 at 8 47 54 PM" src="https://github.com/user-attachments/assets/b7e7f1ff-1ae7-4a6d-bcd3-6b69195f5a4b" /><img width="1004" height="30" alt="Touch Bar Shot 2026-11-28 at 8 49 35 PM" src="https://github.com/user-attachments/assets/fb5c0781-ec56-418c-9270-34f838633418" />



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

<img width="335" height="277" alt="Screenshot 2026-11-28 at 8 39 16 PM" src="https://github.com/user-attachments/assets/a9299b88-e637-4f07-adea-87e38406df73" />

## Uninstall
```bash
./install.sh --uninstall
```
