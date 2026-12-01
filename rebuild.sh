#!/usr/bin/env bash
# Usage: ./rebuild.sh [mac|mini]   (no argument: pick by this machine's name)
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
[[ "$DIR" == "$HOME/.dotfiles" ]] || ln -sfn "$DIR" "$HOME/.dotfiles"

host="${1:-}"
if [[ -z "$host" ]]; then
  name="$(scutil --get LocalHostName)"
  case "$name" in
    DavidMacPro) host=mac ;;
    mini) host=mini ;;
    # A fresh mini is only renamed to "mini" by its first rebuild.
    *) echo "Unknown machine '$name'. Run: $0 mac|mini" >&2; exit 1 ;;
  esac
fi

if command -v darwin-rebuild >/dev/null 2>&1; then
  exec sudo darwin-rebuild switch --flake "$HOME/.dotfiles#$host"
else
  # First run on a fresh Mac: darwin-rebuild isn't installed yet.
  exec sudo nix run github:nix-darwin/nix-darwin/nix-darwin-26.05#darwin-rebuild -- \
    switch --flake "$HOME/.dotfiles#$host"
fi
