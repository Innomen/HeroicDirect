#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/heroicdirect"
DEST_DIR="$HOME/.local/bin"
DEST="$DEST_DIR/heroicdirect"

if [[ ! -f "$SRC" ]]; then
    echo "heroicdirect not found at $SRC" >&2
    exit 1
fi

mkdir -p "$DEST_DIR"
chmod +x "$SRC"

if [[ -e "$DEST" || -L "$DEST" ]]; then
    if [[ "$(readlink -f "$DEST" 2>/dev/null || true)" == "$SRC" ]]; then
        echo "Already installed at $DEST"
    else
        echo "Replacing existing $DEST"
        rm -f "$DEST"
        ln -s "$SRC" "$DEST"
    fi
else
    ln -s "$SRC" "$DEST"
    echo "Installed: $DEST -> $SRC"
fi

case ":$PATH:" in
    *":$DEST_DIR:"*) ;;
    *) echo "Note: $DEST_DIR is not on your PATH. Add it to your shell config." ;;
esac

echo "Done. Try: heroicdirect list"
