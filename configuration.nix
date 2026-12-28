{pkgs, ...}: {
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 5;
  boot.loader.efi.canTouchEfiVariables = true;

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = ["nix-command" "flakes"];
  nix.settings.auto-optimise-store = true;

  programs.nh.clean = {
    enable = true;
    dates = "daily";
    extraArgs = "--keep 5";
  };

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Jerusalem";
  i18n.defaultLocale = "en_US.UTF-8";

  services.xserver.xkb = {
    layout = "us,ru";
    options = "grp:caps_toggle";
  };

  services.smartd = {
    enable = true;
    notifications.systembus-notify.enable = true;
  };

  services.btrfs.autoScrub = {
    enable = true;
    interval = "weekly";
    fileSystems = ["/"];
  };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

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

  programs.git = {
    enable = true;
    config = {
      user.name = "lunobe";
      user.email = "257240031+Lunobe@users.noreply.github.com";
      init.defaultBranch = "main";
    };
  };

  programs.ssh.knownHosts = {
    "github.com".publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl";
  };

  services.desktopManager.plasma6.enable = true;
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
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

  programs.bash.interactiveShellInit = ''
    # unlike smartd, autoScrub doesn't output anything itself
    systemctl --failed --quiet --no-pager
  '';

  environment.systemPackages = with pkgs; [
    firefox
    vim
    vesktop
    telegram-desktop
    prismlauncher
    claude-code
    wl-clipboard
  ];

  system.stateVersion = "26.05";
}
