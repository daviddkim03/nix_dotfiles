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
    finder.AppleShowAllFiles = true;       # show hidden files
    finder.ShowPathbar = true;             # path bar at the bottom of windows
    trackpad.Clicking = true;              # tap to click
    screencapture.type = "jpg";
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
    # Off on purpose: an auto-update makes brew re-launch itself with a
    # stripped PATH (nix-homebrew's wrapper then overwrites HOMEBREW_PATH), so
    # brew bundle can't find mas or code and the rebuild stops before
    # home-manager. Run `brew update` by hand to see newer formulae.
    onActivation.autoUpdate = false;
    onActivation.extraFlags = [ "--force" ];

    # Third-party taps. Cleanup untaps any tap not listed here.
    taps = [
      "meta/fb"  # renamed from facebook/fb upstream
      "mobile-dev-inc/tap"
      "steipete/tap"
      "supabase/tap"
    ];

    # Top-level formulae (`brew leaves`). Dependencies are kept automatically.
    # NOTE: jq and starship are provided by nix (see home.nix), so they're
    # intentionally NOT listed here - avoid re-adding (double copies).
    # NOTE: tailscale is per host (hosts/*.nix): the mini runs this formula, the
    # laptop the app. Don't add it here - two Tailscales on one Mac conflict.
    brews = [
      "cmake"
      "cmatrix"
      "cocoapods"
      "colima"
      "commitizen"
      "coreutils"  # gls, which the ls alias in home.nix runs
      "docker"
      "docker-compose"
      "eza"
      "ffmpeg"
      "gh"
      "ghostscript"
      "git"
      "herdr"
      "htop"
      "livekit"
      "lld"
      "makensis"
      "meta/fb/idb-companion"
      "mobile-dev-inc/tap/maestro"
      "mosh"  # roaming ssh between the laptop and the mini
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
      "tmux"
      "uv"
      "vite"
      "watchman"
      "wget"
      "xcodegen"
      "xcodes"
    ];
    # Casks for every Mac. Laptop-only ones live in hosts/mac.nix.
    casks = [
      "android-commandlinetools"
      "brave-browser"
      "claude"  # desktop app; unlike claude-code, its zap only touches ~/Library
      # claude-code is intentionally NOT a cask - installed natively at
      # ~/.local/bin/claude (self-updating). The cask's `zap` deletes the native
      # install + ~/.claude config, so re-adding it here is a data-loss trap.
      "codex"
      "codexbar"
      "font-hack-nerd-font"
      "gcloud-cli"
      "google-chrome"
      "jordanbaird-ice"
      "maccy"
      "parsec"
      "raycast"
      "scroll-reverser"
      "utm"
      "visual-studio-code"
      "wezterm"
      "zoom"
    ];

    # No masApps on purpose: once any App Store app is listed, cleanup
    # uninstalls every App Store app that isn't (it removed GarageBand, iMovie
    # and the iWork apps from the mini). Install App Store apps by hand:
    # KakaoTalk, Microsoft Excel, Xcode.

    # VS Code extensions. With cleanup on, an extension installed later that
    # isn't listed here gets uninstalled on the next rebuild.
    vscode = [
      "anthropic.claude-code"
      "catppuccin.catppuccin-vsc"
      "ms-vscode-remote.remote-containers"
      "ms-vscode-remote.remote-ssh"
      "ms-vscode-remote.remote-ssh-edit"
      "ms-vscode-remote.remote-wsl"
      "ms-vscode-remote.vscode-remote-extensionpack"
      "ms-vscode.remote-explorer"
      "ms-vscode.remote-server"
    ];
  };
}