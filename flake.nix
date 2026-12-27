{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  inputs.nix-flatpak.url = "github:gmodena/nix-flatpak?ref=latest";

  outputs = {nixpkgs, nix-flatpak, ...}: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      modules = [
        nix-flatpak.nixosModules.nix-flatpak
        ./hardware-configuration.nix
        ./configuration.nix
      ];
    };
  };
}
