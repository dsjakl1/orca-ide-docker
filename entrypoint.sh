#!/usr/bin/env bash
set -euo pipefail

export HOME=/home/orca
export ELECTRON_DISABLE_SANDBOX=1
export DBUS_SESSION_BUS_ADDRESS=/dev/null

mkdir -p /home/orca/.config/orca
rm -f /home/orca/.config/orca/SingletonLock \
      /home/orca/.config/orca/SingletonSocket \
      /home/orca/.config/orca/SingletonCookie \
      /home/orca/.config/orca/orcad.lock
chown -R 1000:1000 /home/orca

PORT="${ORCA_PORT:-6768}"
BIND="${ORCA_BIND:-0.0.0.0}"
ARGS=(serve --bind "$BIND" --port "$PORT" --allow-public)
if [ -n "${ORCA_PAIRING_ADDRESS:-}" ]; then
  ARGS+=(--pairing-address "$ORCA_PAIRING_ADDRESS")
fi

exec gosu orca xvfb-run -a /opt/Orca/resources/bin/orca-ide "${ARGS[@]}"
