#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.local/share/nemo/actions"
mkdir -p "$DEST/send-as-attachment"

cp "$SCRIPT_DIR/send-as-attachment.nemo_action" "$DEST/"
cp "$SCRIPT_DIR/send-as-attachment/nemo-send-attachment" "$DEST/send-as-attachment/"
chmod +x "$DEST/send-as-attachment/nemo-send-attachment"

sed -i "s|<send-as-attachment/nemo-send-attachment>|$DEST/send-as-attachment/nemo-send-attachment|" "$DEST/send-as-attachment.nemo_action"

nemo -q >/dev/null 2>&1 || true
echo "Done! 'Send as attachment' installed in Nemo."
