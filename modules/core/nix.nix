{
  inputs,
  username,
  config,
  pkgs,
  ...
}:

let
  substituters = [
    "https://cache.nixos.org"

    "https://puiyq.cachix.org"
    "https://nix-community.cachix.org"
    "https://nyx-cache.chaotic.cx/"
  ];

  mkSubstituter = urls: map (url: { inherit url; }) urls;
in
{
  imports = [ inputs.omniflake.flakes.selector4nix.nixosModules.selector4nix ];

  nix = {
    package = pkgs.nixVersions.latest;

    daemonCPUSchedPolicy = "idle";
    daemonIOSchedClass = "idle";
    channel.enable = false;
    settings = {
      use-xdg-base-directories = true;
      auto-allocate-uids = true;
      auto-optimise-store = true;
      allow-import-from-derivation = false;
      keep-going = true;
      use-cgroups = true;
      http3 = true;

      experimental-features = [
        "auto-allocate-uids"
        "nix-command"
        "flakes"
        "cgroups"
        "pipe-operators"
      ];

      system-features = [
        "gccarch-znver4"
        "uid-range"
      ];

      inherit substituters;

      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="

        "puiyq.cachix.org-1:x3l4E/KXWxCSELeZlxB52NVOfof240vPjIZUEQp5RHw="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "nyx-cache.chaotic.cx:dJxTrgMC3V3cFfyIiBQDQorG6k1LsqurH/srpMSq7qk="
      ];

      trusted-users = [ "${username}" ];
      allowed-users = [ "@users" ];
    };
    extraOptions = ''
      !include ${config.sops.templates."access-tokens".path}
    '';
  };

  services.selector4nix = {
    enable = true;
    configureSubstituter = "overwrite";
    settings = {
      substituters = mkSubstituter substituters;
    };
  };
}
