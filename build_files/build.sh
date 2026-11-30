#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

# Base packages
dnf5 install -y \
  git \
  neovim \
  tmux \
  zsh

# General packages
dnf5 install -y \
  brave-origin \
  kitty

# Just recipes
echo "Adding Regulus OS just recipes"
echo "import \"/usr/share/regulus-os/just/regulus.just\"" >>/usr/share/ublue-os/just/60-custom.just

# Tweak Gnome Keyboard Delay
gsettings set org.gnome.desktop.peripherals.keyboard repeat-interval 25
gsettings set org.gnome.desktop.peripherals.keyboard delay 200

systemctl enable podman.socket
