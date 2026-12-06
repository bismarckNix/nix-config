{
  programs.umbriel.settings = {
    layout = {
      mode = "scrolling";
      gap = 8;
      width_presets = [
        0.333
        0.5
        0.667
      ];
      scrolling = {
        default_width_fraction = 0.5;
        center_underfull_strip = true;
      };
      dwindle = {
        preserve_split = false;
      };
      master = {
        position = "left";
        default_width_fraction = 0.6;
      };
    };
  };
}
