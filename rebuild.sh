#!/usr/bin/env bash
# Usage: ./rebuild.sh [mac|mini]   (no argument: pick by this machine's name)
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
[[ "$DIR" == "$HOME/.dotfiles" ]] || ln -sfn "$DIR" "$HOME/.dotfiles"

# This machine's config, by its name. A fresh Mac has no known name yet: a
# fresh mini is only renamed to "mini" by its first rebuild.
name="$(scutil --get LocalHostName)"
case "$name" in
  DavidMacPro) this=mac ;;
  mini) this=mini ;;
  *) this="" ;;
esac

host="${1:-$this}"
if [[ -z "$host" ]]; then
  echo "Unknown machine '$name'. Run: $0 mac|mini" >&2
  exit 1
fi
# Refuse another Mac's config: it would install that Mac's apps here, and its
# cleanup would uninstall this one's (on the mini: tailscale, its way in).
if [[ -n "$this" && "$host" != "$this" ]]; then
  echo "This is the $this ('$name'), not the $host. Run: $0" >&2
  exit 1
fi

if command -v darwin-rebuild >/dev/null 2>&1; then
  exec sudo darwin-rebuild switch --flake "$HOME/.dotfiles#$host"
else
  # First run on a fresh Mac: darwin-rebuild isn't installed yet.
  exec sudo nix run github:nix-darwin/nix-darwin/nix-darwin-26.05#darwin-rebuild -- \
    switch --flake "$HOME/.dotfiles#$host"
fi
