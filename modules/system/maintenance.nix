{...}: {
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
}
