{ ... }:

{
  # Determinate already manages the Nix daemon, so nix-darwin shouldn't.
  nix.enable = false;

  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = "aarch64-darwin"; # use x86_64-darwin for Intel CPU

  system.primaryUser = "br0k3r";
  users.users.br0k3r = {
    home = "/Users/br0k3r";
  };
  system.stateVersion = 6;

  system.defaults = {
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      KeyRepeat = 2;          # fast key repeat
      InitialKeyRepeat = 15;  # short delay before repeat
      # Keep the menu bar always visible. Must be *declared* (not just left
      # commented): the stored default is currently 1, and an unset value means
      # nix-darwin never resets it - so the bar keeps auto-hiding. Set to true
      # if you ever actually want the auto-hide-on-hover behavior back.
      _HIHideMenuBar = false;
      AppleShowAllExtensions = true;
    };
    dock.autohide = true;
    finder.FXPreferredViewStyle = "Nlsv";  # list view by default
    finder.CreateDesktop = false;          # clean desktop
    trackpad.Clicking = true;              # tap to click
  };

  nix-homebrew = {
    enable = true;
    user = "br0k3r";
    # Take over the pre-existing /opt/homebrew. This deletes the old Homebrew
    # install and re-creates it under nix-homebrew management, KEEPING every
    # already-installed formula/cask. Without this, activation aborts at
    # "setting up Homebrew" and never reaches home-manager.
    autoMigrate = true;
  };

  homebrew = {
    enable = true;
    # Enable ONLY after a clean rebuild confirms every installed brew/cask
    # below is listed — otherwise "zap" uninstalls (and wipes data for)
    # anything not declared here.
    onActivation.cleanup = "zap";
    onActivation.autoUpdate = true;
    onActivation.extraFlags = [ "--force" ];

    # Third-party taps. Cleanup untaps any tap not listed here.
    taps = [
      "facebook/fb"
      "mobile-dev-inc/tap"
      "steipete/tap"
      "supabase/tap"
    ];

    # Top-level formulae (`brew leaves`). Dependencies are kept automatically.
    # NOTE: jq, starship, and the git binary are provided by nix (see home.nix),
    # so they're intentionally NOT listed here - avoid re-adding (double copies).
    brews = [
      "cask"
      "cmake"
      "cmatrix"
      "cocoapods"
      "colima"
      "commitizen"
      "docker"
      "docker-compose"
      "eza"
      "facebook/fb/idb-companion"
      "ffmpeg"
      "gh"
      "ghostscript"
      "git"
      "herdr"
      "htop"
      "livekit"
      "lld"
      "makensis"
      "mobile-dev-inc/tap/maestro"
      "nvm"
      "openjdk@17"
      "openjdk@21"
      "pkgconf"
      "pnpm"
      "postgresql@16"
      "qt"
      "railway"
      "rustup"
      "stockfish"
      "supabase/tap/supabase"
      "swiftformat"
      "swiftlint"
      "tailscale"
      "uv"
      "vite"
      "watchman"
      "wget"
      "xcodegen"
      "xcodes"
    ];
    casks = [
      "android-commandlinetools"
      "bitwarden"
      "brave-browser"
      "calibre"
      # claude-code is intentionally NOT a cask - installed natively at
      # ~/.local/bin/claude (self-updating). The cask's `zap` deletes the native
      # install + ~/.claude config, so re-adding it here is a data-loss trap.
      "codex"
      "codexbar"
      "discord"
      "firefox"
      "flameshot"
      "flutter"
      "font-hack-nerd-font"
      "gcloud-cli"
      "google-chrome"
      "iterm2"
      "jordanbaird-ice"
      "maccy"
      "ngrok"
      "raycast"
      "rectangle"
      "shotcut"
      "utm"
      "visual-studio-code"
      "vlc"
      "wezterm"
      "zoom"
    ];
  };
}