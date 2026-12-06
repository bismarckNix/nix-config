{ pkgs, ... }: {
  services = {
    libinput = {
      enable = true;
      mouse = {
        accelProfile = "flat";
        accelSpeed = "-0.4";
      };
    };

    xserver = {
      enable = true;
      excludePackages = with pkgs; [ xterm ];
    };
  };
}
