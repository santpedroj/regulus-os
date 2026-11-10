#!/usr/bin/env bash
set -euo pipefail

# Final cleanup: package transactions and image configuration are complete.
dnf5 clean all
rm -rf /var/lib/dnf/* /var/log/dnf*
rm -rf /run/dnf /run/selinux-policy
rm -rf /tmp/* /var/tmp/* /var/cache/dnf/*

# Keep the RPM database integrity check last, after all package operations.
bash "$(dirname "${BASH_SOURCE[0]}")/shared/verify-rpmdb.sh"
