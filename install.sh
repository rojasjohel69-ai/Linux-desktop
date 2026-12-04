#!/bin/bash
set -e

echo "WARNING: This script is only for minimal systems."
echo "It only installs and configures the desktop."
echo "Make sure you have the firmware already installed."

echo "[1/5] Updating the system..."
sudo pacman -Syu --noconfirm

echo "[2/5] Installing graphical tools..."
graficos=(
  hyprland
  hyprpaper
  wofi
  swaybg
  sddm
  xdg-desktop-portal-hyprland
  xdg-desktop-portal-gtk
  qt6-base
  qt6-declarative
  noctalia
  gsettings-desktop-schemas
)
sudo pacman -S --needed --noconfirm "${graficos[@]}"

echo "[3/5] Setting audio system..."
audio=(
  pipewire
  pipewire-audio
  pipewire-pulse
  wireplumber
  alsa-utils
)
sudo pacman -S --needed --noconfirm "${audio[@]}"

echo "[4/5] Installing utilities..."
utilidades=(
  kitty
  alacritty
  thunar
  ttf-dejavu
  ttf-liberation
  nerd-fonts-jetbrains-mono
  fastfetch
  htop
  git
  unzip
  playerctl
  networkmanager
  network-manager-applet
)
sudo pacman -S --needed --noconfirm "${utilidades[@]}"

echo "[5/5] Enabling SDDM service"
sudo systemctl enable sddm.service
sudo systemctl enable --now network manager
echo "[6/6] Configuring Hyprland autostart for Noctalia..."
mkdir -p "$HOME/.config/hypr"
cat > "$HOME/.config/hypr/hyprland.conf" << 'EOF'
hl.bind("Hyprland.start", function()
 hl.exec_md("noctalia")
end)
EOF   


echo ""
echo "All packages installed. Finish your configuration as you want. Goodbye."
echo "You can copy the configs from the repo for Hyprland."   
