{pkgs, ...}: {
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = ["nix-command" "flakes"];
  nix.settings.auto-optimise-store = true;
  # expose nixpkgs as <nixpkgs> so nixd can validate packages and options
  nix.nixPath = [ "nixpkgs=${pkgs.path}" ];
}
