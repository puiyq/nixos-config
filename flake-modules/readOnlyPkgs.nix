{ inputs, ... }:
{
  perSystem =
    { system, ... }:
    let
      overlays = [
        inputs.omniflake.flakes.selector4nix.overlays.default
        inputs.omniflake.flakes.niets.overlays.full
        inputs.chaotic.overlays.cache-friendly
        inputs.wowtype.overlays.default
        inputs.mynur.overlays.default
        inputs.self.overlays.default
      ];

      mkPkgs =
        extraConfig:
        import inputs.nixpkgs {
          inherit system overlays;
          config = {
            allowUnfree = true;
          }
          // extraConfig;
        };
    in
    {
      _module.args = {
        pkgs = mkPkgs { };
        rocmPkgs = mkPkgs {
          rocmSupport = true;
        };
      };
    };
}
