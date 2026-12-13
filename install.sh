#!/usr/bin/env bash
# Copyright (C) 2026 Alex (OpenSimWheel)
# SPDX-License-Identifier: GPL-3.0-or-later
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
echo "=== Installazione OpenSimWheel Linux Sim-Racing udev Rules ==="

CMD="install -m 644 '$SCRIPT_DIR/rules/99-opensimwheel-devices.rules' /etc/udev/rules.d/ && \
     install -m 644 '$SCRIPT_DIR/rules/98-pxn-vd10-pidff.rules' /etc/udev/rules.d/ && \
     udevadm control --reload-rules && \
     udevadm trigger --subsystem-match=input --subsystem-match=hidraw --subsystem-match=tty"

if [ "$EUID" -eq 0 ]; then
    bash -c "$CMD"
elif [ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ] && command -v pkexec >/dev/null 2>&1; then
    pkexec bash -c "$CMD" || sudo bash -c "$CMD"
else
    sudo bash -c "$CMD"
fi

echo "[OK] Regole udev installate e attive! Scollega e ricollega le periferiche USB se necessario."
