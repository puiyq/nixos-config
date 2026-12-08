{ pkgs, hostname, ... }:
{
  home.packages = with pkgs; [
    # keep-sorted start block=yes
    (lib.mkIf (hostname == "popipa") geteduroam)
    (lycosa.override { zoomFactor = if (hostname == "roselia") then "1.25" else "1.65"; })
    (vesktop.override {
      withTTS = false;
      withSystemVencord = true;
    })
    # (bilibili-tui.override { withMpv = false; })
    # evtest
    # fractal
    # remmina
    # zotero
    _7zz
    adwaita-icon-theme
    ayugram-desktop
    brightnessctl
    bubblewrap
    cryptsetup
    curlie
    ddcutil
    gdu # Graphical Disk Usage
    glow
    lm_sensors
    microfetch
    nautilus
    nix-tree
    nixfmt-rs
    pciutils # Collection Of Tools For Inspecting PCI Devices
    pilinara
    python3
    rage
    rom
    satty
    sops
    unrar # Tool For Handling .rar Files
    unzip # Tool For Handling .zip Files
    usbutils # Good Tools For USB Devices
    vivaldi
    wget # Tool For Fetching Files With Links
    wl-clipboard-rs
    # keep-sorted end
  ];

  programs = {
    aria2.enable = true;
    fd = {
      enable = true;
      hidden = true;
      ignores = [
        ".git/"
        ".jj/"
      ];
    };
    jq.enable = true;
    ripgrep.enable = true;
    zapzap.enable = true;
  };
}
