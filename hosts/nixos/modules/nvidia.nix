{
  config,
  pkgs,
  lib,
  ...
}:
{
  boot.initrd.kernelModules = [
    "nvidia"
    "nvidia_modeset"
    "nvidia_uvm"
    "nvidia_drm"
  ];

  hardware = {
    cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

    graphics = {
      enable = true;
      extraPackages = with pkgs; [ nvidia-vaapi-driver ];
      enable32Bit = true;
    };

    nvidia = {
      open = true;
      modesetting.enable = true;
      powerManagement.enable = true;
      package = config.boot.kernelPackages.nvidiaPackages.latest;
    };

    i2c.enable = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  environment = {
    systemPackages = with pkgs; [ vulkan-tools ];
    sessionVariables.LD_LIBRARY_PATH = [ "/run/opengl-driver/lib" ];
  };
}
