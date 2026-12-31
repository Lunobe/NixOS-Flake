{...}: {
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
}
