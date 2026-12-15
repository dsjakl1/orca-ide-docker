#!/usr/bin/env bash
set -euo pipefail

mkdir -p /home/orca
chown -R 1000:1000 /home/orca

PORT="${ORCA_PORT:-6768}"
ARGS=(--no-sandbox serve --port "$PORT")
if [ -n "${ORCA_PAIRING_ADDRESS:-}" ]; then
  ARGS+=(--pairing-address "$ORCA_PAIRING_ADDRESS")
fi

exec gosu orca xvfb-run -a /opt/Orca/orca-ide "${ARGS[@]}"
