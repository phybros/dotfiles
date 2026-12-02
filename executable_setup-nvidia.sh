#!/usr/bin/env bash
set -euo pipefail

### ------------------------------------------------------------
### 1. Enable multilib
### ------------------------------------------------------------

PACMAN_CONF="/etc/pacman.conf"
MULTILIB_BLOCK="[multilib]
Include = /etc/pacman.d/mirrorlist"

if ! grep -q "^[[:space:]]*\[multilib\]" "$PACMAN_CONF"; then
  echo "Adding multilib block to pacman.conf..."
  printf "\n%s\n" "$MULTILIB_BLOCK" | sudo tee -a "$PACMAN_CONF" >/dev/null
else
  echo "Multilib already enabled."
fi

### ------------------------------------------------------------
### 2. Update system
### ------------------------------------------------------------

echo "Updating system packages..."
sudo pacman -Syu --noconfirm

### ------------------------------------------------------------
### 3. Install NVIDIA packages
### ------------------------------------------------------------

NVIDIA_DRIVER_PACKAGE="nvidia-open-lts"

PACKAGES_TO_INSTALL=(
  "$NVIDIA_DRIVER_PACKAGE"
  "nvidia-utils"
  "lib32-nvidia-utils"
  "egl-wayland"
  "libva-nvidia-driver"
  "qt5-wayland"
  "qt6-wayland"
)

echo "Installing NVIDIA packages..."
sudo pacman -S --needed --noconfirm "${PACKAGES_TO_INSTALL[@]}"

### ------------------------------------------------------------
### 6. Regenerate initramfs
### ------------------------------------------------------------

echo "Regenerating initramfs..."
sudo mkinitcpio -P

### ------------------------------------------------------------
### 7. Finish
### ------------------------------------------------------------

echo "Done! NVIDIA drivers, early modules, and DRM modeset are configured."
echo "Reboot to activate everything."
