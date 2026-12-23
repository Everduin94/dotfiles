#!/usr/bin/env bash
# Link (or unlink) an Omarchy package into $HOME exactly as `stow -t ~ <pkg>` would,
# for machines where GNU stow is not installed yet.
#
#   ./link.sh bash mise bin zsh
#   ./link.sh --unlink bash mise bin zsh
#
# Links are relative, so the repo can move without breaking them. Nothing is
# overwritten: a path that exists and is not a symlink is reported and skipped.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
target="${TARGET:-$HOME}"
unlink=0
if [ "${1:-}" = "--unlink" ]; then
  unlink=1
  shift
fi

[ $# -gt 0 ] || {
  echo "usage: link.sh [--unlink] <package>..." >&2
  exit 2
}

for pkg in "$@"; do
  [ -d "$here/$pkg" ] || {
    echo "no such package: $pkg" >&2
    exit 1
  }
  while IFS= read -r -d '' src; do
    [ -d "$src" ] && continue
    rel=${src#"$here/$pkg/"}
    dst="$target/$rel"
    if [ "$unlink" -eq 1 ]; then
      if [ -L "$dst" ] && [ "$(readlink -f "$dst")" = "$(readlink -f "$src")" ]; then
        rm -f "$dst"
        echo "unlinked $dst"
      fi
      continue
    fi
    mkdir -p "$(dirname "$dst")"
    if [ -e "$dst" ] && [ ! -L "$dst" ]; then
      echo "skipped (exists and is not a symlink): $dst" >&2
      continue
    fi
    ln -sfn "$(realpath --relative-to="$(dirname "$dst")" "$src")" "$dst"
    echo "linked $dst -> $src"
  done < <(find "$here/$pkg" -mindepth 1 -print0 | sort -z)
done
