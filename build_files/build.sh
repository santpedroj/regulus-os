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

systemctl enable podman.socket

# Install Nvidia drivers & rebuild initframs
IMAGE_NAME=kinoite /tmp/akmods-rpms/ublue-os/nvidia-install.sh

KERNEL_VERSION="$(rpm -q --queryformat='%{VERSION}-%{RELEASE}.%{ARCH}' kernel-core)"
export DRACUT_NO_XATTR=1
dracut --no-hostonly --kver "$KERNEL_VERSION" --reproducible --add ostree \
  -f "/usr/lib/modules/$KERNEL_VERSION/initramfs.img"
chmod 0600 "/usr/lib/modules/$KERNEL_VERSION/initramfs.img"
