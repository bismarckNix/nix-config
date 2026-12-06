{ pkgs, ... }: {
  services = {
    flatpak.enable = true;

    fwupd.enable = true;

    gnome.gnome-keyring.enable = true;

    gvfs.enable = true;

    smartd = {
      enable = true;
      notifications.wall.enable = true;
    };

    upower.enable = true;
  };
}
