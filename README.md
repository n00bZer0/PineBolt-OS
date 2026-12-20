# ⚡ PineBolt Security OS

> **Ultra-Lightweight, Bloat-Free Penetration Testing & Security Linux Distribution built on Debian Trixie & Openbox.**

![OS](https://shields.io)
![WM](https://shields.io)
![RAM](https://shields.io)
![License](https://shields.io)

**PineBolt** is a fast, minimal, and modern offensive security operating system engineered for hackers, bug bounty hunters, and security researchers who want maximum speed without heavy desktop bloat or outdated legacy tools.

---

## ✨ Key Features

- **🪶 Ultra-Low Memory Footprint:** Powered by **Openbox**, `tint2`, `rofi`, and `pcmanfm`, booting under **~300 MB RAM**—leaving maximum resources for VMs, wordlists, and heavy scans.
- **🛡️ Curated & Up-to-Date Arsenal:** Pre-loaded only with actively maintained, modern pentesting tools (zero deprecated or unused bloatware).
- **🔄 Universal Command Wrapper:** Switching from Ubuntu, Arch/BlackArch, or Fedora? Use `apt`, `pacman`, `dnf`, or `yum` seamlessly—PineBolt automatically translates package manager commands behind the scenes.
- **🌐 Privacy-First Browsing:** Pre-configured with **Brave Browser** for fast, tracker-free web application testing and research.
- **💿 Live & Installable:** Boot directly from USB in Live mode or install cleanly to disk via the **Calamares** graphical installer.

---

## 🧰 Pre-Installed Security Toolkit

| Category | Tools Included |
| :--- | :--- |
| **Network & Recon** | `nmap`, `masscan`, `netcat`, `wireshark`, `responder` |
| **Web & Fuzzing** | `ffuf`, `gobuster`, `sqlmap`, `nikto` |
| **Wireless Auditing** | `aircrack-ng`, `iw`, `wireless-tools` |
| **Password & Cracking** | `hashcat`, `john`, `hydra`, `seclists` (Curated) |
| **System & Dev** | `git`, `zsh`, `tmux`, `python3`, `pipx`, `htop`, `fastfetch` |

---

## 🔄 Universal Package Command Support

No need to relearn commands if you are coming from another Linux distribution:

| Distro Habit | Command You Type | What PineBolt Executes |
| :--- | :--- | :--- |
| **Debian / Ubuntu** | `sudo apt install <pkg>` | Native `apt install <pkg>` |
| **Arch / BlackArch** | `sudo pacman -S <pkg>` | Auto-translates to `apt install` |
| **Arch Update** | `sudo pacman -Syu` | Auto-translates to `apt update && apt upgrade` |
| **Fedora / RHEL** | `sudo dnf install <pkg>` | Auto-translates to `apt install` |

---

## 🚀 Building PineBolt from Source

### Prerequisites
- A Debian-based host system (Debian 13 / Parrot OS / Kali)
- At least **30 GB** of free disk space
- `live-build`, `git`, `curl`, `wget`

### Build Steps
```bash
git clone https://github.com
cd PineBolt-OS
chmod +x setup-pinebolt.sh
./setup-pinebolt.sh
sudo lb build
```

### Test in QEMU (Without Rebooting)
```bash
qemu-system-x86_64 -m 2048 -cdrom live-image-amd64.hybrid.iso -enable-kvm
```

---

## 📸 Screenshots
*(Add your Openbox desktop, Rofi launcher, and `fastfetch` terminal screenshots here once your ISO finishes building!)*

---

## ⚠️ Legal Disclaimer
**PineBolt Security OS** is built strictly for authorized penetration testing, security research, and educational purposes. Developers assume no liability for misuse or unauthorized activity.
