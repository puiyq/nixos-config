{
  hostname,
  inputs,
  system,
  config,
  username,
  publicKey,
  ...
}:
{
  imports = [ inputs.omniflake.flakes.home-manager.nixosModules.home-manager ];
  home-manager = {
    useGlobalPkgs = true;
    backupFileExtension = "backup";
    overwriteBackup = true;
    extraSpecialArgs = {
      inherit
        username
        hostname
        inputs
        system
        publicKey
        ;
    };
    users.${username} = {
      imports = [ ./../home ];
      home = {
        inherit username;
        homeDirectory = "/home/${username}";
        stateVersion = "26.05";
      };
    };
  };
  xdg.directories.enable = true;
  users.mutableUsers = false;
  users.groups.fuse = { };
  users.users = {
    root.hashedPasswordFile = config.sops.secrets."${host}/root_password".path;
    ${username} = {
      isNormalUser = true;
      hashedPasswordFile = config.sops.secrets."${host}/user_password".path;
      extraGroups = [
        "adbusers"
        "libvirtd"
        "networkmanager"
        "wireshark"
        "gamemode"
        "wheel"
        "render"
        "video"
        "uinput"
        "input"
        "fuse"
      ];
    };
  };
}
