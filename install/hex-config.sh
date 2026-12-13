#!/bin/sh
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
source_file="$repo_dir/mac/hex/.config/hex/hex.config.ts"
target_dir="$HOME/.config/hex"

# Hex refuses a symlinked config (it must live inside ~/.config/hex), so the
# tracked copy is copied instead of stowed. mac/hex/.stow-local-ignore keeps
# stow from linking it.
mkdir -p "$target_dir"
if [ -f "$target_dir/hex.config.ts" ] && [ ! -L "$target_dir/hex.config.ts" ]; then
  cmp -s "$source_file" "$target_dir/hex.config.ts" || cp "$target_dir/hex.config.ts" "$target_dir/hex.config.ts.backup"
fi
cp "$source_file" "$target_dir/hex.config.ts"

if command -v hex >/dev/null 2>&1; then
  hex commands check
else
  echo "Installed Hex config. Approve its exec permission in Hex's Output pane." >&2
fi
