{
  programs.ssh = {
    extraConfig = ''
      Host myhost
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
