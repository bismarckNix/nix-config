{ pkgs, ... }: let
  hplipPatched = pkgs.hplip.overrideAttrs (old: {
    postInstall = (old.postInstall or "") + ''
      sed -i 's/URLopener/OpenerDirector/g' $out/share/hplip/base/device.py
      sed -i 's/\.getcode()/.status()/g' $out/share/hplip/base/device.py
    '';
  });
  hplipWithPluginPatched = pkgs.hplipWithPlugin.overrideAttrs (old: {
    srcs = [
      (builtins.elemAt old.srcs 0)
      (pkgs.fetchurl {
        url = "https://www.openprinting.org/download/printdriver/auxfiles/HP/plugins/hplip-3.26.6-plugin.run";
        hash = "sha256-u4MHEr+sxFZ+hxRSLxNZp0nfNEeGJWyFE+3t8+lFUyU=";
      })
    ];
  });
in {
  services = {
    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

    flatpak.enable = true;

    fwupd.enable = true;

    gnome.gnome-keyring.enable = true;

    gvfs.enable = true;

    libinput = {
      enable = true;
      mouse = {
        accelProfile = "flat";
        accelSpeed = "-0.4";
      };
    };

    power-profiles-daemon.enable = true;

    printing = {
      enable = true;
      drivers = [ hplipWithPluginPatched ];
    };

    smartd = {
      enable = true;
      notifications.wall.enable = true;
    };

    upower.enable = true;

    xserver = {
      enable = true;
      excludePackages = with pkgs; [ xterm ];
    };
  };


  systemd.services.avahi-daemon.serviceConfig.ExecStartPre = "+/run/current-system/sw/bin/rm -f /run/avahi-daemon/pid";


  environment.systemPackages = [ hplipPatched ];
}
