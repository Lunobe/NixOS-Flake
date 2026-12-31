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

  programs.git = {
    enable = true;
    settings = {
      user.name = "lunobe";
      user.email = "257240031+Lunobe@users.noreply.github.com";
      init.defaultBranch = "main";
    };
  };

  programs.zoxide = {
    enable = true;
  };

  programs.bash = {
    enable = true;
    initExtra = ''
      # unlike smartd, autoScrub doesn't output anything itself
      systemctl --failed --quiet --no-pager
    '';
    shellAliases = {
      build = ''sudo nixos-rebuild switch && echo -e "\n\nyou just built the whole fucking system to change one single line?\n"'';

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
