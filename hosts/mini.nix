# Mac mini: always-on dev box, reached from the laptop over Tailscale.
# Shared settings live in configuration.nix and home.nix.
{ ... }:

{
  # Not "devbox": that name is already taken on the tailnet by the Linux box.
  # Also sets LocalHostName, which Tailscale and rebuild.sh go by.
  networking.hostName = "mini";

  # Stay reachable: never sleep, and boot again after a power cut.
  power.sleep.computer = "never";
  power.restartAfterPowerFailure = true;

  # Remote Login (sshd), so `ssh mini` and `mosh mini` work from the laptop.
  services.openssh.enable = true;

  # Claude Code run over ssh or mosh (the `mini` alias) can't read the login
  # keychain, where the intake session below keeps its sign-in, so those
  # sessions keep their own claude.ai login in ~/.claude/.credentials.json:
  # run /login there once. Remote Control for every session is
  # "remoteControlAtStartup": true in ~/.claude/settings.json, set by hand
  # because Claude edits that file itself (/config).

  # Tailscale as the open-source tailscaled (Homebrew formula), not the app:
  # only tailscaled runs before login, so the mini rejoins the tailnet on its
  # own after a reboot. It runs as a root service (`sudo brew services start
  # tailscale`). Rebuilds never upgrade brews, so update it by hand:
  #   brew upgrade tailscale && sudo brew services restart tailscale
  homebrew.brews = [ "tailscale" ];

  # The Remote Control intake session, started at login so the Claude app can
  # reach it after a reboot. Look at it with `tmux -L intake attach`.
  # Login agents only run once someone is logged in, so this relies on
  # automatic login, set outside nix because it needs the password:
  #   sudo sysadminctl -autologin set -userName br0k3r -password -
  # ~/code must also stay trusted in Claude Code, or the session waits at the
  # trust prompt where nobody sees it.
  home-manager.users.br0k3r = { config, pkgs, lib, ... }:
    let
      intake = pkgs.writeShellApplication {
        name = "claude-intake";
        text = ''
          # Its own tmux server, so the default one (where `mini` attaches)
          # keeps starting from mosh: macOS gives everything in a tmux server
          # the privacy access of whatever started it, and this agent lacks
          # the folder access granted to SSH sessions. Homebrew's tmux, since
          # it must be the same version as the one you attach with.
          tmux() { /opt/homebrew/bin/tmux -L intake "$@"; }
          # Already up (a rebuild reloads this agent): leave it alone.
          if tmux has-session -t =intake 2>/dev/null; then exit 0; fi
          # Right after boot the network may still be coming up, and Remote
          # Control stops retrying after 3 failed starts: wait for the API first.
          until /usr/bin/curl -s -o /dev/null --max-time 5 https://api.anthropic.com || ((SECONDS > 300)); do
            sleep 5
          done
          echo "$(date '+%F %T') starting intake (waited ''${SECONDS}s for the network)"
          tmux new-session -d -s intake -c "$HOME/code" \
            "$HOME/.local/bin/claude --dangerously-skip-permissions --remote-control prompt"
        '';
      };
      log = "${config.home.homeDirectory}/Library/Logs/claude-intake.log";
    in
    {
      launchd.agents.claude-intake = {
        enable = true;
        config = {
          # Through a login shell, so the tmux server it starts, and every pane
          # opened in it later, gets the same PATH as a terminal. LANG comes
          # from the terminal (or mosh), not the shell files, so set it here.
          ProgramArguments = [ "/bin/zsh" "-lc" "exec ${lib.getExe intake}" ];
          EnvironmentVariables.LANG = "en_US.UTF-8";
          RunAtLoad = true;
          # tmux outlives this job: don't let launchd clean it up on exit.
          AbandonProcessGroup = true;
          # The tmux server and everything run in it inherit this job's class.
          # Left unset, launchd throttles their CPU and disk.
          ProcessType = "Interactive";
          StandardOutPath = log;
          StandardErrorPath = log;
        };
      };
    };
}
