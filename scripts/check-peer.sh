#!/usr/bin/env sh
# check-peer.sh — verify the choir UI is reachable at http://localhost:3434.
# Used by the SessionStart hook. Exits 0 always; prints a warning to
# stderr if the UI is not responding so the session receives the message
# as context without failing hard.
if curl -sf http://localhost:3434/api/health >/dev/null 2>&1; then
  exit 0
fi
echo "choir-ui: UI not reachable at http://localhost:3434 — run 'sh plugins/ui/scripts/install.sh' to start the service" >&2
exit 0
