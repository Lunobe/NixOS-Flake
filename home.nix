{pkgs, ...}: {
  xdg.configFile."kate/lspclient/settings.json".text = builtins.toJSON {
    servers.nix.servers.nixd = {
      command = [ "nixd" ];
      # point nixd to home-manager options so it can validate them
      settings.nixd.options.home-manager.expr = ''
        (builtins.getFlake "/etc/nixos").nixosConfigurations.nixos.options.home-manager.users.type.getSubOptions []
      '';
    };
  };

  home.packages = with pkgs; [

  ];

  home.stateVersion = "26.05";
}
