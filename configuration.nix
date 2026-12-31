{pkgs, ...}: {
  imports = [
    ./modules/system/services.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 5;
  boot.loader.efi.canTouchEfiVariables = true;

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = ["nix-command" "flakes"];
  nix.settings.auto-optimise-store = true;
  # expose nixpkgs as <nixpkgs> so nixd can validate packages and options
  nix.nixPath = [ "nixpkgs=${pkgs.path}" ];

  programs.nh.clean = {
    enable = true;
    dates = "daily";
    extraArgs = "--keep 5";
  };

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Jerusalem";
  i18n.defaultLocale = "en_US.UTF-8";

  programs.ssh.knownHosts = {
    "github.com".publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl";
  };

  users.users.lunobe = {
    isNormalUser = true;
    extraGroups = ["wheel" "networkmanager"];
  };

  /*
  make me the owner of /etc/nixos

  Z		recursively change perms for existing path
  /etc/nixos	the path
  -		don't change access mode
  lunobe	user
  users		group
  -		age
  -		argument
  */
  systemd.tmpfiles.rules = [
    "Z /etc/nixos - lunobe users - -"
  ];

  # home-manager doesn't have this option, so we put it here
  programs.bash.blesh.enable = true;

  fonts.packages = with pkgs; [
    nerd-fonts.symbols-only
  ];

  environment.systemPackages = with pkgs; [
    vim
  ];

  system.stateVersion = "26.05";
}
