
#!/data/data/com.termux/files/usr/bin/bash

# ==========================================
# Kali NetHunter Rootless Installer
# XFCE Desktop + KeX VNC
# ==========================================

set -Eeuo pipefail

trap 'echo "[ERROR] Installation failed at line $LINENO"; exit 1' ERR

clear

echo "=========================================="
echo "     KALI NETHUNTER ROOTLESS INSTALLER"
echo "=========================================="

# Check Termux environment
if [ -z "${PREFIX:-}" ] || [ ! -d "$PREFIX" ]; then
    echo "[ERROR] This script must run inside Termux."
    exit 1
fi

# Step 1: Update Termux
echo ""
echo "[1/8] Updating Termux..."

pkg update -y
pkg upgrade -y

# Step 2: Storage permission
echo ""
echo "[2/8] Setting up storage..."

termux-setup-storage

# Step 3: Install dependencies
echo ""
echo "[3/8] Installing dependencies..."

pkg install wget -y

# Step 4: Install NetHunter
echo ""
echo "[4/8] Checking Kali NetHunter..."

if ! command -v nethunter >/dev/null 2>&1; then

    echo "Downloading official NetHunter installer..."

    wget -O "$HOME/install-nethunter-termux" \
        https://offs.ec/2MceZWr

    chmod +x "$HOME/install-nethunter-termux"

    echo "Starting NetHunter installation..."

    cd "$HOME"
    ./install-nethunter-termux

    hash -r

else
    echo "NetHunter command already exists."
fi

# Verify NetHunter installation
if ! command -v nethunter >/dev/null 2>&1; then
    echo "[ERROR] NetHunter command not found."
    exit 1
fi

# Step 5: Update Kali
echo ""
echo "[5/8] Updating Kali packages..."

nethunter -r apt update

nethunter -r apt full-upgrade -y

# Step 6: Install XFCE desktop
echo ""
echo "[6/8] Installing XFCE desktop..."

nethunter -r apt install -y \
    kali-desktop-xfce \
    xfce4 \
    xfce4-terminal \
    dbus-x11

# Step 7: Configure KeX
echo ""
echo "[7/8] Configuring KeX..."

echo "Create your KeX password:"
nethunter kex passwd

# Step 8: Start KeX
echo ""
echo "[8/8] Starting KeX VNC server..."

nethunter kex stop || true

nethunter kex &

echo ""
echo "=========================================="
echo "       INSTALLATION COMPLETED!"
echo "=========================================="

echo ""
echo "NetHunter: Installed"
echo "Desktop: XFCE"
echo "VNC: KeX"
echo "Address: 127.0.0.1"
echo "Port: 5901"

echo ""
echo "Open NetHunter KeX Client and connect."
echo "Use the password you created earlier."

echo ""
echo "To stop KeX:"
echo "nethunter kex stop"

echo ""
echo "To start KeX again:"
echo "nethunter kex"

echo ""
echo "=========================================="
