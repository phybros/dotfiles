#!/usr/bin/env bash
set -euo pipefail

### ------------------------------------------------------------
### Enable multilib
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
### Update system
### ------------------------------------------------------------

echo "Updating system packages..."
sudo pacman -Syu --noconfirm

### ------------------------------------------------------------
### Install NVIDIA packages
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
### Regenerate initramfs
### ------------------------------------------------------------

echo "Regenerating initramfs..."
sudo mkinitcpio -P

### ------------------------------------------------------------
### Finish
### ------------------------------------------------------------

echo "Done! NVIDIA drivers are configured."
echo "Reboot to activate everything."
