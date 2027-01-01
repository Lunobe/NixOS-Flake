{pkgs, ...}: {
  imports = [
    ./modules/system/boot.nix
    ./modules/system/nix.nix
    ./modules/system/networking.nix
    ./modules/system/users.nix
    ./modules/system/desktop.nix
    ./modules/system/maintenance.nix
  ];

  time.timeZone = "Asia/Jerusalem";
  i18n.defaultLocale = "en_US.UTF-8";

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

  environment.systemPackages = with pkgs; [
    vim
  ];

  system.stateVersion = "26.05";
}
