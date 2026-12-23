#!/usr/bin/env bash
# Install the keyd config that mirrors the macOS Karabiner rules:
#   caps lock: tap = Escape, hold = Control
#   left alt <-> left super (Super where Alt is)
#
# Needs root: keyd reads /etc/keyd and grabs keyboards at the evdev layer.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)

if ! command -v keyd >/dev/null 2>&1; then
  echo "installing keyd from the Arch repos"
  sudo pacman -S --needed --noconfirm keyd
fi

# Fail before touching /etc if the config does not parse.
keyd check "$here/etc/keyd/default.conf"

sudo install -Dm644 "$here/etc/keyd/default.conf" /etc/keyd/default.conf
sudo systemctl enable keyd
# restart, not reload: right after start the control socket is not up yet and
# `keyd reload` fails with "Failed to connect to /var/run/keyd.socket".
sudo systemctl restart keyd

for _ in $(seq 1 30); do
  [ -S /var/run/keyd.socket ] && break
  sleep 0.1
done

systemctl is-active --quiet keyd || {
  echo "keyd is not running; see: journalctl -u keyd -n 50" >&2
  exit 1
}

echo
echo "keyd is active. verify with: sudo keyd monitor"
echo "caps tap = Esc, caps hold = Ctrl, physical Alt = Super, physical Super = Alt"
