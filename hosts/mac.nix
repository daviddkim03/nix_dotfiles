# MacBook Pro (this laptop). Shared settings live in configuration.nix and
# home.nix; only laptop-specific bits go here.
{ ... }:

{
  # Still installed here but no longer used. Declared only for this machine so
  # `cleanup = "zap"` doesn't uninstall them (and wipe their data) on the next
  # rebuild, while keeping them off the mini. Delete an entry to drop the app.
  homebrew.casks = [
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
    # Attach to the tmux session on the Linux devbox (user comes from ~/.ssh/config).
    programs.zsh.shellAliases.devbox = ''ssh -t devbox "tmux new -A -s main"'';
  };
}
