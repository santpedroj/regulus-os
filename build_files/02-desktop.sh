#!/usr/bin/env bash
set -euo pipefail

# Umbriel
dnf5 install -y --from-repo=terra --setopt=terra.excludepkgs=noctalia \
  nwg-look \
  umbriel-nightly

# Niri
dnf5 install -y \
  niri \
  xdg-desktop-portal-gtk \
  xdg-desktop-portal-gnome

# Install/update Noctalia exclusively from Fedora.
dnf5 install -y --refresh \
  --from-repo=fedora,updates \
  noctalia

# theming
dnf5 install -y \
  adwaita-icon-theme \
  adw-gtk3-theme \
  qt6ct
