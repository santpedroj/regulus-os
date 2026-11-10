#!/bin/bash
set -ouex pipefail

# Install Terra repo
curl -fsSL https://raw.githubusercontent.com/terrapkg/packages/f$(rpm --eval '%{fedora}')/anda/terra/release/terra.repo | pkexec tee /etc/yum.repos.d/terra.repo
rpm-ostree install terra-release terra-gpg-keys

# Terra packages
dnf5 install -y --from-repo=terra --setopt=terra.excludepkgs=noctalia \
  zed

# Apps
dnf5 install -y \
  kitty

# File Manager
dnf5 install -y \
  thunar \
  thunar-archive-plugin \
  thunar-volman \
  file-roller

# Functionality
dnf5 install -y \
  kanshi \
  gnome-keyring \
  gnome-keyring-pam \
  udisks2 \
  gvfs

# Screenshot
dnf5 install -y \
  grim \
  slurp

# CLI
dnf5 install -y \
  git \
  neovim \
  tmux \
  zsh

echo "Adding Regulus OS just recipes"
echo "import \"/usr/share/regulus-os/just/regulus.just\"" >>/usr/share/ublue-os/just/60-custom.just
