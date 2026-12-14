
#!/data/data/com.termux/files/usr/bin/bash

# ==========================================
# Kali NetHunter Rootless + XFCE + KeX
# ==========================================

set -e

echo "=================================="
echo " Updating Termux"
echo "=================================="

pkg update -y
pkg upgrade -y

echo "=================================="
echo " Storage permission"
echo "=================================="

termux-setup-storage

echo "=================================="
echo " Installing required packages"
echo "=================================="

pkg install wget curl proot-distro -y

echo "=================================="
echo " Installing Kali NetHunter"
echo "=================================="

if [ ! -d "$HOME/kali-arm64" ] && [ ! -d "$HOME/kali-aarch64" ]; then
    wget -O install-nethunter-termux https://offs.ec/2MceZWr
    chmod +x install-nethunter-termux
    ./install-nethunter-termux
else
    echo "NetHunter directory already exists."
fi

echo "=================================="
echo " Updating Kali packages"
echo "=================================="

nethunter -- bash -c "apt update && apt full-upgrade -y"

echo "=================================="
echo " Installing XFCE and KeX"
echo "=================================="

nethunter -- bash -c "apt install -y kali-desktop-xfce xfce4 xfce4-terminal dbus-x11"

echo "=================================="
echo " Setting up KeX"
echo "=================================="

echo "Set your KeX password:"
nethunter kex passwd

echo "=================================="
echo " Starting KeX VNC Server"
echo "=================================="

nethunter kex stop || true
nethunter kex &

echo "=================================="
echo " Installation completed!"
echo "=================================="

echo "Connect using NetHunter KeX Client:"
echo "Address: 127.0.0.1"
echo "Port: 5901"
echo "=================================="
