{
  pkgs,
  lib,
  config,
  ...
}:
{
  imports = [
    ../home.nix
  ];
  home.username = lib.mkForce "alexwalpole";
  home.homeDirectory = lib.mkForce "/home/alexwalpole";
  home.file.".icons/default".source = "${pkgs.vanilla-dmz}/share/icons/Vanilla-DMZ";
  home.stateVersion = lib.mkForce "26.05";
}
