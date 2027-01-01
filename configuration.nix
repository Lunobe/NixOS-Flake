{pkgs, ...}: {
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = ["nix-command" "flakes"];
  nix.settings.auto-optimise-store = true;
  # expose nixpkgs as <nixpkgs> so nixd can validate packages and options
  nix.nixPath = [ "nixpkgs=${pkgs.path}" ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 5;
  boot.loader.efi.canTouchEfiVariables = true;

  services.smartd = {
    enable = true;
    notifications.systembus-notify.enable = true;
  };

  services.btrfs.autoScrub = {
    enable = true;
    interval = "weekly";
    fileSystems = ["/"];
  };

  programs.nh.clean = {
    enable = true;
    dates = "daily";
    extraArgs = "--keep 5";
  };

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  programs.ssh.knownHosts = {
    "github.com".publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl";
  };

  time.timeZone = "Asia/Jerusalem";
  i18n.defaultLocale = "en_US.UTF-8";

  services.xserver.xkb = {
    layout = "us,ru";
    options = "grp:caps_toggle";
  };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  services.desktopManager.plasma6.enable = true;
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  fonts.packages = with pkgs; [
    nerd-fonts.symbols-only
  ];

  # home-manager doesn't have this option, so we put it here
  programs.bash.blesh.enable = true;

  programs.steam.enable = true;

  services.flatpak = {
    enable = true;
    update.onActivation = true;
    remotes = [
      {
        name = "flathub";
        location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
      }
    ];
    packages = [
      "org.vinegarhq.Sober"
    ];
    overrides.settings."org.vinegarhq.Sober".Context.filesystems = [
      "xdg-run/discord-ipc-0"
    ];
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

  environment.systemPackages = with pkgs; [
    vim
  ];

  system.stateVersion = "26.05";
}
