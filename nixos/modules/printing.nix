{ pkgs, ... }:
let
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
in
{
  services.printing = {
    enable = true;
    drivers = [ hplipWithPluginPatched ];
  };

  environment.systemPackages = [ hplipPatched ];
}
