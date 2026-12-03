{ lib, ... }:
{
  # TODO: this should not be fucking mkforce
  networking.hostName = lib.mkForce "framework";
  programs.ssh = {

    # is host name here rigth?
    # TODO make host name fucking dynamic from the main machine
    extraConfig = ''
      Host nixos
        Hostname 192.168.1.123
        Port 22
        User user
    '';

  };
  services.openssh = {
    settings = {
      # TODO: this should be dynamic based on the user probably.
      AllowUsers = [ "alexwalpole" ];
    };
  };
}
