{ pkgs, ... }:
{
  services.xserver = {
    # // should be enabled elsewhere
    # enable = true;
    dpi = 192;

    xkb = {
      layout = "us";
      variant = "";
      options = "caps:swapescape,altwin:swap_lalt_lwin";
    };

    libinput = {
      enable = true;
      touchpad.naturalScrolling = true;
    };

  };
}
