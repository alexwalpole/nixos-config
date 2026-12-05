{ pkgs, ... }:
{
  #  ---- not sure if this should be in here ----

  # services.displayManager.defaultSession = "none+i3";
  programs.i3lock.enable = true; # default i3 screen locker

  services.displayManager.defaultSession = "xfce+i3";

  environment.systemPackages = with pkgs; [
    xfce.xfce4-pulseaudio-plugin # Provides panel control and keys integration
  ];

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

    windowManager.dwm = {
      enable = true;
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
    desktopManager.gnome.enable = true;
    displayManager = {
      # gnome related
      gdm.enable = true;

      # lock (login) screen
      lightdm.greeters.slick.enable = true;
    };
  };
}
