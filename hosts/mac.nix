# MacBook Pro (this laptop). Shared settings live in configuration.nix and
# home.nix; only laptop-specific bits go here.
{ ... }:

{
  homebrew.casks = [
    # Tailscale's Standalone app: it updates itself, and unlike the Homebrew
    # formula it can use exit nodes. The mini keeps the formula (see
    # hosts/mini.nix). Never install both on one Mac: they fight over routes/DNS.
    "tailscale-app"

    # Still used here, but Homebrew disabled the cask on 2026-09-01 (it fails
    # Gatekeeper), so a new Mac can't install it. Listed so `cleanup = "zap"`
    # keeps this copy and its settings.
    "flameshot"

    # Still installed here but no longer used. Declared only for this machine so
    # `cleanup = "zap"` doesn't uninstall them (and wipe their data) on the next
    # rebuild, while keeping them off the mini. Delete an entry to drop the app.
    "bitwarden"
    "calibre"
    "discord"
    "firefox"
    "iterm2"
    "ngrok"
    "rectangle"
    "shotcut"
    "vlc"
  ];

  home-manager.users.br0k3r = {
    programs.zsh.shellAliases = {
      # Attach to the tmux session on the Linux devbox (user comes from ~/.ssh/config).
      devbox = ''ssh -t devbox "tmux new -A -s main"'';
      # Same for yca (host and user come from ~/.ssh/config).
      yca = ''ssh -t yca "tmux new -A -s main"'';
      # Same for the Mac mini, over mosh so the session survives sleep and Wi-Fi changes.
      mini = "mosh mini -- tmux new -A -s main";
    };
  };
}
