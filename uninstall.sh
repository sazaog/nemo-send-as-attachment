#!/usr/bin/env bash
set -euo pipefail

DEST="$HOME/.local/share/nemo/actions"
rm -f "$DEST/send-as-attachment.nemo_action"
rm -rf "$DEST/send-as-attachment"

nemo -q >/dev/null 2>&1 || true
echo "Done! 'Send as attachment' removed from Nemo."
