#!/usr/bin/env sh
# install.sh — install and enable the choir-ui systemd user service.
# Idempotent: skips unit creation if it already exists.
set -e

UNIT_NAME="choir-ui.service"
UNIT_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

mkdir -p "$UNIT_DIR"

if [ -f "$UNIT_DIR/$UNIT_NAME" ]; then
  echo "choir-ui: $UNIT_NAME already installed, skipping unit creation"
else
  cp "$REPO_ROOT/scripts/choir-ui.service" "$UNIT_DIR/$UNIT_NAME"
  echo "choir-ui: wrote $UNIT_DIR/$UNIT_NAME"
fi

systemctl --user daemon-reload
systemctl --user enable "$UNIT_NAME"
systemctl --user start "$UNIT_NAME"
echo "choir-ui: service enabled and started"
