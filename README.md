<img src="docs/social-preview.png" alt="LAMPORT OS" width="100%">

# LAMPORT OS

*Built from the smallest unit up.*

LAMPORT OS is a Debian 13 ("trixie") desktop distribution with KDE Plasma 6. It boots as a live system from USB and can be installed to disk with the Calamares installer.

## Related projects

- **[Lamport Wallet](https://github.com/LamportOS/lamport-wallet)** — a terminal Solana wallet. It is not an Electrum fork.
- **[Lamport Browser](https://github.com/LamportOS/lamport-browser)** — Debian Chromium, renamed and themed, with Phantom installed from the Chrome Web Store on first launch. It is not a from-source Chromium fork.

## What's in it

| Feature | How it works | Where |
|---|---|---|
| LAMPORT look | Black wallpaper, `Lamport` color scheme (violet accent), floating centered dock, custom line icons | `config/includes.chroot/usr/share/lamport/`, `.../look-and-feel/org.lamport.desktop/` |
| `token` command | Type `token` in the terminal to print the LAMPORT contract address | `config/includes.chroot/usr/local/bin/token` |
| Lamport Wallet | Terminal Solana wallet: create, import (Phantom-compatible seed path), balance, send, devnet airdrop | `config/includes.chroot/usr/local/bin/lamport-wallet` |
| Solana CLI | Official Anza Agave release in `/opt/solana`, installed during the build | `config/hooks/live/0200-solana-cli.hook.chroot` |
| Lamport Browser | Debian's Chromium, renamed and themed. Phantom is installed from the Chrome Web Store on first launch and pinned to the toolbar | `config/includes.chroot/etc/chromium/policies/managed/lamport.json` |
| OS identity | `/etc/os-release` reports LAMPORT OS 1.0; hostname and live user are `lamport` | `config/hooks/live/0100-lamport-branding.hook.chroot` |

Dock order: Terminal, Wallet, Browser, Files, Discover (apps), Settings.

## Build the ISO

### From Windows (WSL2)

1. One-time setup, in PowerShell **as Administrator**, then restart:

   ```powershell
   wsl --install -d Debian
   ```

2. Open Debian once from the Start menu and create a user.
3. From this folder:

   ```powershell
   .\build-windows.ps1
   ```

### From Debian 13

```bash
sudo ./build.sh
```

The ISO appears in `out/lamport-os-1.0-amd64.iso` with a `.sha256` checksum. The first build downloads about 2–3 GB and takes 20–60 minutes.

## Test it

- **Virtual machine:** in VirtualBox, create a new VM (Linux / Debian 64-bit, 4 GB RAM, EFI enabled), attach the ISO and boot.
- **USB:** write the ISO with [Rufus](https://rufus.ie) (DD mode) or balenaEtcher, then boot your PC from the USB stick.

Live session login: user `lamport`, no password (logs in automatically).

## Source code

- **LAMPORT OS:** everything in this folder.
- **Upstream components:** run `./fetch-sources.sh` on Debian to download:
  - Solana CLI: <https://github.com/anza-xyz/agave> (Apache-2.0)
  - Chromium as packaged by Debian (`apt-get source chromium`)
  - Debian and KDE packages: `apt-get source <package>` for any package in `config/package-lists/`
- **Phantom** is closed source. It is not bundled in the image; Chromium installs it from the Chrome Web Store, so users always get Phantom's official, current build.

## Why the browser isn't a from-source Chromium fork

Compiling Chromium needs about 100 GB of disk, 16 GB+ of RAM and many hours per build, and every security update means rebuilding. LAMPORT OS uses Debian's maintained Chromium package (which gets security fixes through normal updates) and changes its name, icon, theme and extensions with policies. A true compiled fork can be added later on a bigger build machine.

## Customise

- Token address: edit `config/includes.chroot/usr/local/bin/token`.
- Colors: `config/includes.chroot/usr/share/color-schemes/Lamport.colors`.
- Dock apps: `.../org.lamport.desktop/contents/layouts/org.kde.plasma.desktop-layout.js`.
- Packages: `config/package-lists/lamport.list.chroot`.
- Solana version: set `SOLANA_VERSION=v2.x.y` in the build environment (default: `stable`).

## Not done yet

- Boot menu (GRUB) and the Calamares installer still show Debian branding.
- No boot splash (Plymouth) theme yet.
