{
  description = "Bang Dreamer's NixOS flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    empty.url = "github:nix-systems/empty";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    flake-compat = {
      url = "github:lix-project/flake-compat";
      flake = false;
    };
    omniflake = {
      url = "github:fzakaria/omniflake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-parts.follows = "flake-parts";
        flake-compat.follows = "flake-compat";
      };
    };
    mynur = {
      url = "github:puiyq/nurpkgs";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.flake-compat.follows = "flake-compat";
    };
    angrr = {
      url = "github:linyinfeng/angrr";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    chaotic = {
      url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
      inputs = {
        home-manager.follows = "empty";
        flake-schemas.follows = "empty";
      };
    };
    wowtype = {
      url = "github:Gloridust/WowType/release";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    inputs.omniflake.flakes.flake-parts.lib.mkFlake { inherit inputs; } (
      { withSystem, ... }:
      {
        systems = [ "x86_64-linux" ];

        debug = true;
        imports = [
          # keep-sorted start
          ./flake-modules/devshells.nix
          ./flake-modules/overlays.nix
          ./flake-modules/readOnlyPkgs.nix
          ./flake-modules/treefmt.nix
          # keep-sorted end
        ];

        flake.nixosConfigurations = {
          popipa = inputs.nixpkgs.lib.nixosSystem {
            specialArgs = {
              inherit inputs withSystem;
              hostname = "popipa";
              username = "kasumi";
            };
            modules = [
              ./hosts/popipa
              inputs.chaotic.nixosModules.default
              inputs.omniflake.flakes.disko.nixosModules.disko
            ];
          };
          roselia = inputs.nixpkgs.lib.nixosSystem {
            specialArgs = {
              inherit inputs withSystem;
              hostname = "roselia";
              username = "yukina";
            };
            modules = [
              ./hosts/roselia
              inputs.chaotic.nixosModules.default
              inputs.omniflake.flakes.disko.nixosModules.disko
            ];
          };
        };
      }
    );
}
