{
  inputs,
  pkgs,
  lib,
  hostname,
  config,
  ...
}:
{
  imports = [
    ./settings.nix
    inputs.omniflake.flakes.steam-config-nix.nixosModules.default
  ];

  hardware.graphics = {
    enable32Bit = lib.mkOverride 0 (hostname != "roselia");
    package32 = lib.mkIf (hostname == "roselia") (lib.mkOverride 0 pkgs.emptyFile);
  };
  services.pipewire.alsa.support32Bit = lib.mkForce (hostname != "roselia");

  programs = {
    steam = {
      enable = true;
      remotePlay.openFirewall = false;
      dedicatedServer.openFirewall = false;
      protontricks = {
        enable = true;
        package = pkgs.protontricks.override {
          steam = config.programs.steam.package;
        };
      };
    };

    gamemode = {
      enable = true;
      settings = {
        custom =
          let
            systemctl = lib.getExe' config.systemd.package "systemctl";
          in
          {
            start = "${pkgs.writeShellScript "gamemode-start" ''
              ${systemctl} stop beesd@root.service
              ${systemctl} --user stop gslapper
            ''}";

            end = "${pkgs.writeShellScript "gamemode-end" ''
              ${systemctl} start beesd@root.service
              ${systemctl} --user start gslapper
            ''}";
          };
        gpu = {
          apply_gpu_optimisations = "accept-responsibility";
          gpu_device = 1;
          amd_performance_level = "high";
        };
      };
    };
  };
}
