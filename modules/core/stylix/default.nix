{
  pkgs,
  inputs,
  ...
}:
{
  imports = [ inputs.omniflake.flakes.stylix.nixosModules.stylix ];

  stylix = {
    enable = true;
    image = ../../../assets/images/wallpapers/Win11Girl.png;
    base16Scheme = ./catppuccin-mocha.yaml;
    polarity = "dark";
    overlays.enable = false;
    opacity.popups = 0.85;
    targets = {
      limine.colors.enable = false;
      gtksourceview.enable = false;
      chromium.enable = false;
    };
    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
      size = 24;
    };
    fonts = {
      monospace = {
        package = pkgs.nerd-fonts.iosevka-term;
        name = "IosevkaTerm Nerd Font Mono";
      };
      sansSerif = {
        package = pkgs.montserrat;
        name = "Montserrat";
      };
      serif = {
        package = pkgs.montserrat;
        name = "Montserrat";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
      sizes = {
        applications = 14;
        terminal = 14;
        desktop = 14;
        popups = 14;
      };
    };
  };
}
