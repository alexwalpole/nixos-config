{ pkgs, ... }:
{
  #  ---- not sure if this should be in here ----

  # services.displayManager.defaultSession = "none+i3";
  programs.i3lock.enable = true; # default i3 screen locker

  services.displayManager.defaultSession = "xfce+i3";
  # --- end ---

  services.xserver = {
    enable = true;

    desktopManager = {
      xterm.enable = false;

      # works with i3
      xfce = {
        enable = true;
        noDesktop = true;
        enableXfwm = false;
      };
    };

    windowManager.i3 = {
      enable = true;
      extraPackages = with pkgs; [
        dmenu
        i3status
        i3lock
      ];
    };

    # GNOME Desktop Environment.
    desktopManager.gnome.enable = false;
    displayManager = {
      # gnome related
      gdm.enable = false;

      # lock (login) screen
      lightdm.greeters.slick.enable = true;
    };
  };
}
