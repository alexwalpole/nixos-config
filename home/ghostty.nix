{ pkgs, config, ... }:
let
  themeArgToGhosttyTheme = {
    tokyonight = "TokyoNight";
    tokyonight-moon = "TokyoNight Moon";
    catppuccin-mocha = "Catppuccin Mocha";
    catppuccin = "Catppuccin Mocha";
    catppuccin-latte = "Catppuccin Latte";
    catppuccin-macchiato = "Catppuccin Macchiato";
    catppuccin-frappe = "Catppuccin Frappe";
    nightfox = "nightfox";
    dawnfox = "Dawnfox";
    rose-pine = "Rose Pine";
    rose-pine-dawn = "Rose Pine Dawn";
    rose-pine-moon = "Rose Pine Moon";
    kanagawa = "Kanagawa Wave";
    dracula = "Dracula";
    oxocarbon = "Oxocarbon";
    melange = "Melange Dark";
    gruvbox = "Gruvbox Dark";
    gruvbox-material = "Gruvbox Material Dark";
    nord = "Nord";
    default = "Nvim Light";
    vague = "Vague";
  };

in
{
  options.ghostty = {
    theme = pkgs.lib.mkOption {
      type = pkgs.lib.types.enum (builtins.attrNames themeArgToGhosttyTheme);
      default = "tokyonight";
      description = "Theme for Ghostty terminal.";
    };
  };
  config = {
    programs.ghostty = {

      enable = true;

      enableFishIntegration = true;
      settings = {
        theme = themeArgToGhosttyTheme.${config.ghostty.theme};
        window-decoration = "none";
        shell-integration = "fish";
        shell-integration-features = true;
        macos-titlebar-style = "hidden";
        window-height = 40;
        window-width = 140;
        font-size = 18;
        font-feature = [
          "-calt"
          "-liga"
          "-dlig"
        ];
        font-family = "Iosevka Nerd Font Mono";
        # font-family = "JetBrainsMono Nerd Font Mono";
        font-style = "Medium";
        font-style-bold = "Bold";
        font-style-italic = "Medium Italic";
        font-style-bold-italic = "Bold Italic";
        adjust-cell-height = 16;
        command = "${config.home.profileDirectory}/bin/fish --login --interactive";
      };
    };
  };
}
