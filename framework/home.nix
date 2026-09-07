
{ pkgs, lib, config, ... }:
{
  imports = [
    ../home.nix
  ];
  home.username = lib.mkForce "alexwalpole";
  home.homeDirectory = lib.mkForce "/home/alexwalpole";

  home.stateVersion = lib.mkForce "26.05";
}
