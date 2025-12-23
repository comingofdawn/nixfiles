{
  description = "Dawn's Flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
 };

  outputs = { self, nixpkgs,  ... }: {

    nixosModules.nordvpn = import ./modules/nordvpn/default.nix;

    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./configuration.nix
        self.nixosModules.nordvpn
      ];
    };
  };
}

