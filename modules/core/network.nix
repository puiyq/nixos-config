{
  hostname,
  ...
}:
{
  networking = {
    hostName = hostname;

    useDHCP = false;
    useNetworkd = hostname == "roselia";
    modemmanager.enable = false;
    networkmanager = {
      enable = hostname == "popipa";
      dns = "systemd-resolved";
    };

    nftables.enable = true;
    firewall = {
      enable = true;
      allowedTCPPorts = [ ];
      allowedUDPPorts = [ ];
    };
  };

  boot.initrd.systemd.network.wait-online.enable = false;
  systemd.network.wait-online.enable = false;

  services = {
    resolved.enable = true;
    ntpd-rs = {
      enable = true;
      useNetworkingTimeServers = true;
    };
  };
}
