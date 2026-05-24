{
  pkgs,
  ...
}:
{
  programs.vivaldi = {
    enable = true;
    package = pkgs.vivaldi;

    extensions = [
      "fdjamakpfbbddfjaooikfcpapjohcfmg" # dashlane
      "dhdgffkkebhmkfjojejmpbldmpobfkfo" # tampermonkey
      # "chlffgpmiacpedhhbkiomidkjlcfhogd" # pushbullet
      # "mbniclmhobmnbdlbpiphghaielnnpgdp" # lightshot
      # "gcbommkclmclpchllfjekcdonpmejbdp" # https everywhere
      # "cjpalhdlnbpafiamejdnhcphjbkeiagm" # ublock origin
    ];
  };
}
