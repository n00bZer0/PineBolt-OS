#!/bin/bash
set -e

cd /mnt/data/pinebolt-build

echo "[1/5] Base Configuration (Debian Trixie) सेट हो रहा है..."
lb config \
  --distribution trixie \
  --archive-areas "main contrib non-free non-free-firmware" \
  --debian-installer live \
  --iso-application "PineBolt Security OS" \
  --iso-volume "PineBolt"

mkdir -p config/package-lists
mkdir -p config/includes.chroot/etc/skel/.config/openbox
mkdir -p config/includes.chroot/usr/local/bin
mkdir -p config/hooks/live

echo "[2/5] Low-RAM Openbox और Core सिस्टम पैकेज जोड़े जा रहे हैं..."
cat << 'PKG' > config/package-lists/pinebolt-core.list.chroot
xorg
openbox
obconf
tint2
rofi
pcmanfm
lxterminal
nitrogen
network-manager-gnome
pulseaudio
pavucontrol
calamares
calamares-settings-debian
git
curl
wget
unzip
zsh
tmux
htop
neofetch
python3-pip
pipx
PKG

echo "[3/5] सिर्फ अपडेटेड और काम के Pentesting Tools जोड़े जा रहे हैं..."
cat << 'SEC' > config/package-lists/pinebolt-security.list.chroot
nmap
masscan
wireshark
aircrack-ng
sqlmap
nikto
hydra
john
hashcat
netcat-traditional
responder
seclists
ffuf
gobuster
SEC

echo "[4/5] Openbox Autostart और PineBolt Branding सेट की जा रही है..."
cat << 'OB' > config/includes.chroot/etc/skel/.config/openbox/autostart
tint2 &
nm-applet &
nitrogen --restore &
OB

cat << 'OSREL' > config/includes.chroot/etc/os-release
PRETTY_NAME="PineBolt Security OS 1.0"
NAME="PineBolt"
VERSION_ID="1.0"
VERSION="1.0 (Bolt)"
ID=pinebolt
ID_LIKE=debian
HOME_URL="https://pinebolt.local"
OSREL

echo "[5/5] Universal Command Wrapper (pacman, dnf, yum -> apt) बनाया जा रहा है..."
cat << 'PAC' > config/includes.chroot/usr/local/bin/pacman
#!/bin/bash
map_pkg() {
    case "$1" in
        base-devel) echo "build-essential" ;;
        linux-headers) echo "linux-headers-amd64" ;;
        *) echo "$1" ;;
    esac
}

case "$1" in
    -S)
        shift
        PKGS=()
        for p in "$@"; do PKGS+=("$(map_pkg "$p")"); done
        echo "[PineBolt Universal] Translating to: apt install ${PKGS[*]}"
        sudo apt update && sudo apt install -y "${PKGS[@]}"
        ;;
    -Syu|-Syyu)
        echo "[PineBolt Universal] Updating system..."
        sudo apt update && sudo apt upgrade -y
        ;;
    -R|-Rs|-Rns)
        shift
        sudo apt remove -y "$@"
        ;;
    -Ss)
        shift
        apt search "$@"
        ;;
    *)
        sudo apt "$@"
        ;;
esac
PAC
chmod +x config/includes.chroot/usr/local/bin/pacman

cat << 'DNF' > config/includes.chroot/usr/local/bin/dnf
#!/bin/bash
case "$1" in
    install|remove|search|update|upgrade)
        CMD="$1"
        shift
        echo "[PineBolt Universal] Translating to: apt $CMD $*"
        sudo apt "$CMD" -y "$@"
        ;;
    *)
        sudo apt "$@"
        ;;
esac
DNF
chmod +x config/includes.chroot/usr/local/bin/dnf
ln -sf /usr/local/bin/dnf config/includes.chroot/usr/local/bin/yum

echo "Setup पूरा हो गया! अब आप ISO बिल्ड कर सकते हैं।"
