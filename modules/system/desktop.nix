{pkgs, ...}: {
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
}
