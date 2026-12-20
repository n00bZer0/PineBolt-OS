# ⚡ PineBolt Security OS

> **A lightweight, fast-booting penetration testing distribution built on Debian 13 (Trixie) and Openbox, with a curated toolset that stays up to date.**

![Base](https://img.shields.io/badge/Base-Debian%2013%20Trixie-A81D33?logo=debian&logoColor=white)
![Desktop](https://img.shields.io/badge/Desktop-Openbox-2E3440)
![Idle RAM](https://img.shields.io/badge/Idle%20RAM-~370%20MB-2ea44f)
![Boot](https://img.shields.io/badge/Boot-~6%20s-2ea44f)
![Build](https://img.shields.io/badge/Build-live--build-blue)

PineBolt is built for pentesters, red teamers, bug bounty hunters and security researchers who want a fast, low-footprint system that leaves RAM and CPU for scans, VMs and wordlists. There is no heavy desktop environment and no pile of abandoned tools: if a tool is dead or superseded, it is not in the image.

---

## Table of Contents

- [Highlights](#-highlights)
- [Measured Performance](#-measured-performance)
- [Pre-installed Toolkit](#-pre-installed-toolkit)
- [On-demand Tool Tiers](#-on-demand-tool-tiers)
- [Universal Package Commands](#-universal-package-commands)
- [Keeping Tools Up to Date](#-keeping-tools-up-to-date)
- [Quick Start](#-quick-start)
- [Building from Source](#-building-from-source)
- [Customization](#-customization)
- [Known Limitations](#-known-limitations)
- [Legal Disclaimer](#-legal-disclaimer)

---

## ✨ Highlights

- **Low memory footprint.** Openbox, tint2, rofi and PCManFM, started straight from `startx` on tty1. No display manager, no desktop environment daemons.
- **Fast boot.** Minimal base (`debootstrap --variant=minbase`), zstd-compressed squashfs, and boot-time noise masked (apt timers, ModemManager, CUPS, Avahi, NetworkManager-wait-online).
- **Actively maintained tools only.** Network-facing and recon tools are pulled from their official GitHub releases at build time, not from frozen distro packages, so they are current instead of years old.
- **Modern replacements, not legacy tools.** NetExec instead of CrackMapExec, enum4linux-ng instead of enum4linux, feroxbuster/ffuf instead of dirb/dirbuster.
- **Universal package commands.** `apt`, `pacman`, `dnf`, `yum`, `zypper` and `apk` syntax all work. See [Universal Package Commands](#-universal-package-commands).
- **Modular by design.** The base image stays small. Active Directory, wireless, reverse engineering, mobile, cloud and forensics toolsets install on demand with one command.
- **One-command updates.** `pinebolt-update` refreshes every GitHub-sourced binary, pipx tool, Responder, SecLists and nuclei templates.
- **Live and installable.** Boot from USB in live mode, or install to disk with the Calamares graphical installer.

---

## 📊 Measured Performance

Measured on a fresh live boot in a virtual machine with **2 GB RAM**:

| Metric | Result |
| :--- | :--- |
| RAM used at idle desktop | **~370 MiB** (`free -h`) |
| Time to graphical target | **5.8 s total** (2.1 s kernel + 3.7 s userspace, `systemd-analyze`) |

Bare-metal numbers vary with hardware, firmware and attached devices. To measure on your own machine:

```bash
free -h
systemd-analyze
systemd-analyze blame | head
```

---

## 🧰 Pre-installed Toolkit

The default image ships a working pentest baseline. Package-installed tools come from Debian; the rest are fetched from their upstream release pages when the ISO is built.

| Category | Tools |
| :--- | :--- |
| **Recon & asset discovery** | `subfinder`, `httpx`, `dnsx`, `katana`, `naabu`, `nmap`, `masscan`, `whois`, `dig` (bind9-dnsutils), `whatweb`, `wafw00f` |
| **Web & fuzzing** | `nuclei`, `ffuf`, `feroxbuster`, `gobuster`, `dalfox`, `sqlmap`, `nikto` |
| **Secrets scanning** | `trufflehog`, `gitleaks` |
| **Network & MITM** | `wireshark`, `tshark`, `tcpdump`, `bettercap`, `responder`, `socat`, `netcat`, `chisel`, `proxychains4`, `tor` |
| **Passwords & cracking** | `hashcat`, `john`, `hydra`, SecLists (Discovery, Fuzzing, Usernames, Common and Default Credentials, Payloads) |
| **Analysis** | `binwalk`, `exiftool` |
| **System & dev** | `git`, `curl`, `wget`, `zsh`, `tmux`, `htop`, `python3`, `pipx`, `fastfetch`, Firefox ESR |

Tool versions are whatever is latest when you build. Anything fetched from GitHub is re-checked by `pinebolt-update`.

---

## 📦 On-demand Tool Tiers

Heavier or specialised toolsets are not in the base ISO. Install them only when you need them:

```bash
sudo pinebolt-tool list                # show available tiers
sudo pinebolt-tool install ad          # install one tier
sudo pinebolt-tool install all         # everything except "heavy"
```

| Tier | Contents |
| :--- | :--- |
| `ad` | NetExec, impacket, certipy-ad, BloodHound.py, bloodyAD, mitm6, Coercer, pypykatz, enum4linux-ng, ldapdomaindump, evil-winrm, smbclient, nbtscan, snmp, onesixtyone, ldap-utils |
| `wifi` | aircrack-ng, iw, hcxdumptool, hcxtools, kismet, wifite, macchanger, hostapd |
| `re` | gdb, yara, radare2, pwntools, ropper |
| `mobile` | adb, apktool, frida-tools, objection |
| `cloud` | awscli, prowler, ScoutSuite, pacu |
| `forensics` | sleuthkit, foremost, bulk-extractor, volatility3 |
| `heavy` | exploitdb, Metasploit Framework, Burp Suite Community |

The tier definitions live in `/usr/share/pinebolt/tools.yaml`, so you can edit or extend them.

---

## 🔄 Universal Package Commands

Coming from another distribution? Use the commands you already know. PineBolt translates them to `apt` behind the scenes and maps package names where they differ (for example `base-devel` becomes `build-essential`, `bind-tools` becomes `bind9-dnsutils`).

| You type | PineBolt runs |
| :--- | :--- |
| `pacman -S <pkg>` | `apt-get install -y <pkg>` |
| `pacman -Syu` | `apt-get update && apt-get upgrade -y` |
| `pacman -Ss <term>` | `apt-cache search <term>` |
| `pacman -Rns <pkg>` | `apt-get purge -y <pkg>` |
| `pacman -Qi <pkg>` | `apt-cache show <pkg>` |
| `dnf` / `yum install <pkg>` | `apt-get install -y <pkg>` |
| `dnf` / `yum remove <pkg>` | `apt-get remove -y <pkg>` |
| `dnf` / `yum search <term>` | `apt-cache search <term>` |
| `dnf` / `yum upgrade` | `apt-get update && apt-get upgrade -y` |
| `zypper in` / `rm` / `se` / `up` | install / remove / search / upgrade |
| `apk add` / `del` / `search` / `upgrade` | install / remove / search / upgrade |

If a package is not in the Debian repositories but belongs to one of the [on-demand tiers](#-on-demand-tool-tiers), the wrapper tells you which tier to install:

```text
$ dnf install netexec
[PineBolt] 'netexec' is an on-demand module -> sudo pinebolt-tool install ad
```

Native `apt` is never overridden and keeps working exactly as usual. The wrapper uses a plain, editable name map at `/usr/share/pinebolt/pkgmap.tsv`. Pull requests that add mappings are welcome.

---

## 🔁 Keeping Tools Up to Date

```bash
sudo pinebolt-update
```

This refreshes, in one go:

- All GitHub-release binaries (`subfinder`, `httpx`, `nuclei`, `katana`, `dnsx`, `naabu`, `feroxbuster`, `trufflehog`, `gitleaks`, `dalfox`, `chisel`)
- nuclei templates
- Responder and the SecLists subset
- Every tool installed through pipx

The list of binaries lives in `/usr/share/pinebolt/binaries.list` (repository, asset pattern, binary name), so adding a new GitHub-released tool is a one-line change.

---

## 🚀 Quick Start

1. Download the ISO and verify it:
   ```bash
   sha256sum -c PineBolt-Security-OS-2.0-amd64.iso.sha256
   ```
2. Write it to a USB drive. **Double-check the target device; `dd` overwrites it without asking.**
   ```bash
   sudo dd if=PineBolt-Security-OS-2.0-amd64.iso of=/dev/sdX bs=4M status=progress conv=fsync
   ```
3. Boot from the USB drive.

**Live session login:** user `user`, password `live`. The live user has passwordless `sudo`. Change this immediately on any installed system.

### Desktop shortcuts

| Shortcut | Action |
| :--- | :--- |
| `Super + Space` | Application launcher (rofi) |
| `Super + Enter` | Terminal |

### Test in a VM first

```bash
qemu-system-x86_64 -m 2048 -enable-kvm -cdrom PineBolt-Security-OS-2.0-amd64.iso
```

---
### Installing to Disk (Optional)
To install PineBolt permanently on your SSD/HDD or VM:
- Double-click **Install PineBolt OS** on the desktop, launch it from `Super + Space`, or run:
  ```bash
  sudo pinebolt-install

## 🛠 Building from Source

### Requirements

- A Debian-based host with root access (Debian 13 in a VM or container is the most reliable choice; Kali and Parrot also work)
- At least **30 GB** of free disk space
- An internet connection (packages and tools are downloaded during the build)

The script installs `live-build`, `debootstrap`, `squashfs-tools`, `xorriso` and the other host dependencies itself.

### Build

```bash
git clone https://github.com/n00bZer0/PineBolt-OS.git
cd PineBolt-OS
chmod +x build-pinebolt.sh
sudo ./build-pinebolt.sh
```

A full build typically takes 30 to 90 minutes depending on your connection. The result is:

```text
pinebolt-build/PineBolt-Security-OS-2.0-amd64.iso
pinebolt-build/PineBolt-Security-OS-2.0-amd64.iso.sha256
pinebolt-build/build.log
```

### Build options

Set these as environment variables (use `sudo -E` or `sudo env VAR=value ...` so sudo passes them through):

| Variable | Default | Purpose |
| :--- | :--- | :--- |
| `VERSION` | `2.0` | Version string used in the ISO name and branding |
| `WITH_CALAMARES` | `1` | Set to `0` to build a live-only ISO without the graphical installer |
| `BUILD_DIR` | `./pinebolt-build` | Where the build happens |
| `ASSETS_DIR` | `./pinebolt-assets` | Folder holding your wallpaper and logo (see below) |
| `GITHUB_TOKEN` | unset | Avoids GitHub API rate limits while fetching tool releases |

Example:

```bash
sudo env VERSION=2.1 WITH_CALAMARES=0 ./build-pinebolt.sh
```

### Branding assets

Put your images in `pinebolt-assets/` next to the script:

| File | Used for |
| :--- | :--- |
| `pinebolt.jpg` (or `.png`) | Desktop wallpaper |
| `pinebolt-logo.jpg` (or `.png`) | Logo; converted to PNG for the installer and system |

The folder sits outside the live-build `config/` directory, so a clean rebuild never deletes your artwork. If matching images are found inside an older `config/` directory, the script copies them to the assets folder before cleaning.

### If a package or tool is skipped

Optional packages and GitHub downloads never abort the build. Anything that could not be installed is reported:

```bash
grep SKIP pinebolt-build/build.log           # on the build host
cat /usr/share/pinebolt/skipped-packages.txt  # inside the running system
```

---

## 🎛 Customization

| What | Where (inside the ISO) |
| :--- | :--- |
| Add or remove tool tiers | `/usr/share/pinebolt/tools.yaml` |
| GitHub-released binaries | `/usr/share/pinebolt/binaries.list` |
| Package-name translations | `/usr/share/pinebolt/pkgmap.tsv` |
| Optional Debian packages | `/usr/share/pinebolt/optional-packages.txt` |
| Openbox autostart and keybinds | `~/.config/openbox/` (defaults come from `/etc/skel`) |

To change what ships in the ISO, edit the matching section of `build-pinebolt.sh` (package lists, hooks and included files are all generated from that one file) and rebuild.

---

## ⚠️ Known Limitations

- **AUR and BlackArch packages are not supported.** The package wrapper translates commands and package names, but it can only install what exists in the Debian repositories or in `tools.yaml`.
- **The graphical installer deserves a test run.** Try an install in a VM before relying on it for a real disk.
- **Wireshark and other capture tools** need `sudo` (or membership in the `wireshark` group) to sniff interfaces.
- **Wordlists are a curated subset.** Only the useful SecLists directories are included to keep the image lean. `rockyou.txt` is not bundled; download it separately if you need it.
- **Firefox ESR is the bundled browser.** It keeps memory use and image size reasonable. Install any other browser with your usual package command.

---

## 🤝 Contributing

Issues and pull requests are welcome, especially for:

- Additional package-name mappings in `pkgmap.tsv`
- New actively maintained tools (please include the upstream project and its last release date)
- Boot-time and memory-footprint improvements, with `systemd-analyze` / `free -h` numbers

Tool policy: a tool belongs in PineBolt only if it is actively maintained, installs cleanly on Debian Trixie, and runs (`--version` or `--help`) after install. Archived and superseded projects are not accepted.

---

## ⚖️ Legal Disclaimer

**PineBolt Security OS** is intended for authorized penetration testing, security research and education. Only test systems and networks you own or have explicit written permission to assess. The authors and contributors accept no liability for misuse or for any damage caused by this software.

---

## 📄 License

This project is licensed under the **GNU General Public License v3.0 (GPL-3.0)** — see the [LICENSE](LICENSE) file for details.

