#!/usr/bin/env bash
set -euo pipefail

# Remove inherited GNOME Shell extensions
dnf5 remove -y \
  gnome-shell-extension-appindicator \
  gnome-shell-extension-apps-menu \
  gnome-shell-extension-auto-move-windows \
  gnome-shell-extension-drive-menu \
  gnome-shell-extension-launch-new-instance ||
  true

# Remove GNOME-specific services no longer required.
dnf5 remove -y \
  gnome-remote-desktop \
  rygel \
  tracker-miners ||
  true

# Remove unused dependencies.
dnf5 autoremove -y || true

# Validate package dependency consistency.
dnf5 check
