#!/bin/bash
set -ouex pipefail

systemctl set-default graphical.target
systemctl enable podman.socket
