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

  # Tailscale as the open-source tailscaled (Homebrew formula), not the app:
  # only tailscaled runs before login, so the mini rejoins the tailnet on its
  # own after a reboot. It runs as a root service (`sudo brew services start
  # tailscale`). Rebuilds never upgrade brews, so update it by hand:
  #   brew upgrade tailscale && sudo brew services restart tailscale
  homebrew.brews = [ "tailscale" ];
}
