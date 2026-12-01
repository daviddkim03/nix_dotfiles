{
  description = "dotfiles";

  inputs = {
    # Use `github:NixOS/nixpkgs/nixpkgs-26.05-darwin` to use Nixpkgs 26.05.
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";
    # Use `github:nix-darwin/nix-darwin/nix-darwin-26.05` to use Nixpkgs 26.05.
    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";

    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
 };

  outputs = inputs@{ self, nix-darwin, nixpkgs, nix-homebrew, home-manager }:
    let
      # Every Mac gets the shared config; hostModule adds that machine's extras.
      mkDarwin = hostModule: nix-darwin.lib.darwinSystem {
        modules = [
          ./configuration.nix
          hostModule
          nix-homebrew.darwinModules.nix-homebrew
          home-manager.darwinModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            # Move pre-existing dotfiles aside instead of aborting activation.
            home-manager.backupFileExtension = "hm-backup";
            home-manager.users.br0k3r = import ./home.nix;
          }
        ];
      };
    in
    {
      darwinConfigurations."mac" = mkDarwin ./hosts/mac.nix;   # MacBook Pro (this laptop)
      darwinConfigurations."mini" = mkDarwin ./hosts/mini.nix; # Mac mini dev box
    };
}
