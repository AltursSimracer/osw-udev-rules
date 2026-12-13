#!/usr/bin/env bash
set -e
CMD="rm -f /etc/udev/rules.d/99-opensimwheel-devices.rules /etc/udev/rules.d/98-pxn-vd10-pidff.rules && udevadm control --reload-rules"
if [ "$EUID" -eq 0 ]; then bash -c "$CMD"; else sudo bash -c "$CMD"; fi
echo "[OK] Regole udev OpenSimWheel rimosse."
