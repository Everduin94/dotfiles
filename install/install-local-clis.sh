#!/usr/bin/env bash

# Links locally-developed CLIs into the global npm bin so they can be called
# from any terminal. Each entry is "<repo-path>:<expected-bin-name>".
# Requires the repo to already be cloned.

set -euo pipefail

export NVM_DIR="$HOME/.nvm"

if [[ -s "$NVM_DIR/nvm.sh" ]]; then
  # shellcheck source=/dev/null
  . "$NVM_DIR/nvm.sh"
fi

if ! command -v npm >/dev/null 2>&1; then
  echo "npm not found. Run install/install-node.sh first."
  exit 1
fi

link_local_cli() {
  local repo="$1"
  local bin="$2"

  if [[ ! -d "$repo" ]]; then
    echo "skip: $repo not found"
    return 0
  fi

  echo "linking: $repo ($bin)"
  (
    cd "$repo"
    [[ -d node_modules ]] || npm install
    [[ -f package.json ]] && npm run build --silent
    npm link --silent
  )

  if command -v "$bin" >/dev/null 2>&1; then
    echo "  ok: $(command -v "$bin")"
  else
    echo "  warn: $bin not on PATH (restart shell?)"
  fi
}

link_local_cli "$HOME/dev/better-prompts" better-prompts

echo
echo "Done."
echo "Installed local CLI links."
