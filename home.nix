{pkgs, self, ...}: {
  imports = [
    ./modules/home/shell.nix
  ];

  xdg.configFile."kate/lspclient/settings.json".text = builtins.toJSON {
    servers.nix.servers.nixd = {
      command = [ "nixd" ];
      # point nixd to home-manager options so it can validate them
      settings.nixd.options.home-manager.expr = ''
        (builtins.getFlake "${self.outPath}").nixosConfigurations.nixos.options.home-manager.users.type.getSubOptions []
      '';
    };
  };

  programs.git = {
    enable = true;
    settings = {
      user.name = "lunobe";
      user.email = "257240031+Lunobe@users.noreply.github.com";
      init.defaultBranch = "main";
    };
  };

  programs.opencode = {
    enable = true;
    settings = {
      websearch.provider = "exa";
    };
  };

  home.packages = with pkgs; [
    firefox
    vesktop
    telegram-desktop
    prismlauncher
    eza
    _7zz
    wl-clipboard
    antigravity-cli
    nixd
    nixfmt
  ];

  home.stateVersion = "26.05";
}
