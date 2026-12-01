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
}
