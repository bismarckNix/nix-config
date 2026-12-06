{
  networking = {
    firewall = {
      enable = true;
    };

    hosts = {
      "18.65.39.105" = [ "tr.rbxcdn.com" ];
    };

    networkmanager = {
      enable = true;
      wifi.macAddress = "random";
    };
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  systemd.services.avahi-daemon.serviceConfig.ExecStartPre =
    "+/run/current-system/sw/bin/rm -f /run/avahi-daemon/pid";
}
