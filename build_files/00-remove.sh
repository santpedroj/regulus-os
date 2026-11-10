#!/usr/bin/env bash
set -xeuo pipefail

# GNOME desktop removal
# Fedora Silverblue / bootc custom image

# Remove GNOME desktop applications
dnf5 remove -y \
  gnome-boxes \
  gnome-connections \
  gnome-text-editor \
  gnome-calculator \
  gnome-calendar \
  gnome-characters \
  gnome-clocks \
  gnome-contacts \
  gnome-maps \
  gnome-weather \
  gnome-tour \
  gnome-user-docs \
  gnome-logs \
  gnome-font-viewer \
  gnome-color-manager \
  gnome-disk-utility \
  gnome-system-monitor \
  gnome-remote-desktop \
  gnome-screenshot \
  baobab \
  evince \
  evince-djvu \
  loupe \
  snapshot \
  simple-scan \
  sushi \
  totem \
  yelp ||
  true

# Remove GNOME desktop shell and session
dnf5 remove -y \
  gnome-shell \
  gnome-shell-common \
  gnome-session \
  gnome-session-wayland-session \
  gnome-classic-session \
  gnome-control-center \
  gnome-settings-daemon \
  gnome-initial-setup \
  gnome-software \
  gnome-software-rpm-ostree \
  gnome-backgrounds ||
  true

# Remove GNOME display manager
dnf5 remove -y \
  gdm ||
  true

# Remove GNOME-specific desktop integration
dnf5 remove -y \
  gnome-browser-connector \
  gnome-user-share \
  gnome-shell-extension-apps-menu \
  gnome-shell-extension-auto-move-windows \
  gnome-shell-extension-drive-menu \
  gnome-shell-extension-launch-new-instance ||
  true

# Remove GNOME-specific background services
dnf5 remove -y \
  rygel \
  tracker \
  tracker-miners ||
  true

# Remove GNOME-specific input method packages
dnf5 remove -y \
  ibus-anthy \
  ibus-anthy-python \
  ibus-hangul \
  ibus-libpinyin \
  ibus-pinyin \
  ibus-m17n \
  ibus-typing-booster \
  ibus-chewing \
  ibus-table \
  ibus-table-chinese \
  ibus-table-chinese-cangjie \
  ibus-table-chinese-quick ||
  true

# Remove GNOME session files
rm -f /usr/share/wayland-sessions/gnome.desktop
rm -f /usr/share/xsessions/gnome.desktop
rm -f /usr/share/xsessions/gnome-classic.desktop

# Remove GNOME initial setup autostart
rm -f /etc/xdg/autostart/gnome-initial-setup-first-login.desktop

# Remove GNOME-specific application launchers
rm -f /usr/share/applications/org.gnome.Tour.desktop

# Remove GNOME-specific user documentation
rm -rf /usr/share/help/C/gnome-user-docs

# Remove GNOME-specific package leftovers
dnf5 remove -y \
  gnome-classic-session \
  gnome-session-xsession ||
  true
