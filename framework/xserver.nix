{
  services.xserver = {
    dpi = 192;

    xkb = {
      layout = "us";
      variant = "";
      options = "caps:swapescape,altwin:swap_lalt_lwin";
    };

    libinput = {
      enable = true;
      touchpad = {
        naturalScrolling = true;
        # accelSpeed = "-0.5";
        # accelProfile = "flat";
        additionalOptions = ''
          Option "ScrollPixelDistance" "40"
        '';
      };
    };
  };
}
