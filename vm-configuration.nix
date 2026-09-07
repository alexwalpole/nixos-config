{ config, pkgs, ... }:
{
  imports = [
    <home-manager/nixos>
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  # attempt to get home maanger to work
  # home-manager.useGlobalPkgs = true;
  # home-manager.useUserPackages = true;

  # 3. Assign your standalone home.nix to the live CD's user account
  home-manager.users.alexw = import ./home.nix;
  users.users.alexw.initialPassword = "test";

  # users.users.alice = {
  #   isNormalUser = true;
  #   extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
  #   initialPassword = "test";
  # };
  #
  # 1. Define your own user account instead of 'nixos'
  users.users.alexw = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    # Creates the user with a blank password so auto-login works cleanly
    password = "";
  };

  # 2. Tell the installer profile to auto-login to your account instead
  services.getty.helpLine = "Log in as alexw";
  services.displayManager.autoLogin.user = "alexw";
  environment.systemPackages = with pkgs; [
    cowsay
    lolcat
  ];

  system.stateVersion = "26.05";
}
