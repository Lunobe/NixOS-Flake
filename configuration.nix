{pkgs, ...}: {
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


  programs.zoxide = {
    enable = true;
  };

  programs.bash = {
    blesh.enable = true;
    interactiveShellInit = ''
      # unlike smartd, autoScrub doesn't output anything itself
      systemctl --failed --quiet --no-pager
    '';
    shellAliases = {
      build = ''sudo nixos-rebuild switch && echo -e "\n\n" && echo -e "\nyou just built the whole fucking system to change one single line?\n\n"'';

      svim = "sudo -E vim";
      clear = "command clear; printf '\\e[3J'";
      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";
      c = "clear";
      cl = "clear";
      tb = "nc paste.lunobe.xyz 9999";
      "7z" = "7zz";

      eza = "eza --icons=auto --group-directories-first";

      ls = "eza";
      l = "eza -1";
      la = "eza -1a";
      ll = "eza -l";
      lla = "eza -la";

      ld = "eza -D";
      lld = "eza -lD";
      lf = "eza -f";
      llf = "eza -lf";

      lsz = "eza -l --sort=size";
      lsx = "eza -l --sort=extension";
      ltm = "eza -l --sort=modified";
      lcr = "eza -l --sort=created";

      lgit = "eza -l --git";
      lx = "eza -lbhHigUmuS --git";

      lt = "eza --tree --level=3";
      lta = "eza -a --tree --level=3";
      llt = "eza -l --tree --level=3";
      llta = "eza -la --tree --level=3";
    };
  };

  programs.starship = {
    enable = true;
    presets = ["nerd-font-symbols"];
    settings = {
      format = "$all$cmd_duration\n$character";
      sudo.disabled = false;
      git_metrics.disabled = false;
      status.disabled = false;
      git_status = {
        modified = "Mod";
        untracked = "New";
        staged = "Stg";
        deleted = "Del";
        renamed = "Ren";
        ahead = "Ahd";
        behind = "Bhd";
        diverged = "Div";
        conflicted = "Cnf";
        stashed = "Sth";
        typechanged = "Typ";
      };
    };
  };

  fonts.packages = with pkgs; [
    nerd-fonts.symbols-only
  ];

  environment.etc."opencode/opencode.json".text = builtins.toJSON {
    "$schema" = "https://opencode.ai/config.json";
    websearch.provider = "exa";
  };

  environment.systemPackages = with pkgs; [
    firefox
    vim
    vesktop
    telegram-desktop
    prismlauncher
    eza
    _7zz
    opencode
    wl-clipboard
    antigravity-cli
    nixd
    nixfmt
  ];

  system.stateVersion = "26.05";
}
