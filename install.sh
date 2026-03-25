#!/bin/bash
# curl -fsSL <raw URL>/install.sh | bash
set -euo pipefail

REPO="https://raw.githubusercontent.com/WangeSpyAI/git-cleanup/main"
DEST="${HOME}/.local/bin"

mkdir -p "$DEST"
curl -fsSL "$REPO/git-cleanup" -o "$DEST/git-cleanup"
chmod +x "$DEST/git-cleanup"
echo "インストール完了: $DEST/git-cleanup"
