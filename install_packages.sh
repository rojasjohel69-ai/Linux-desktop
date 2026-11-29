#!/bin/bash 
set -e
echo "WARNING: This script it's only for minimal systems, this only install and configure the desktop"
echo "Make sure you have the firmware already installed"

echo "[1/5] updating the system..."
sudo pacman -Syu --noconfirm

echo "[2/5] Installing graphical tools..."
sudo pacman -S --needed --noconfirm \
 hyprland \
 hyprpaper \
 wofi \
 swaybg \
 sddm \
 xdg-desktop-portal-hyprland \
 xdg-desktop-portal-gtk \
 qt6-base \
 qt6-declarative \
 noctalia \
 gsettings-desktop-schemas 
 
echo "[3/5] Setting audio system..."
sudo pacman -S --needed --noconfirm
 pipewire \ 
 pipwire-audio \
 pipewire-pulse \
 wireplumber \
 alsa-utils 

echo "[4/5] Installing utilities..."
sudo pacman -S --needed -noconfirm  
 kitty \
 alacritty \
 thunar \
 ttf-dejavu \
 ttf-liberation \
 nerd-fonts \
 fastfetch \
 htop \
 git \
 unzip \ 
 playerctl \

echo "[5/5] enabling SDDM service"
sudo systemctl sddm.service 


echo "The packages has been installed, finish your configuration as you want, goodbye"
echo "You can copy the configs in the repo for Hyprland"
