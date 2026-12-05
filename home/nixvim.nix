{
  config,
  pkgs,
  lib,
  ...
}:
let
  nixvim = import (
    builtins.fetchGit {
      url = "https://github.com/nix-community/nixvim";
      # If you are not running an unstable channel of nixpkgs, select the corresponding branch of Nixvim
      ref = "nixos-26.05";
    }
  );
  homeDir = config.home.homeDirectory;
  # thing = lib.nixvim.plugins.mkNeovimPlugin {
  #   name = "vim-closer";
  #   maintaners = with lib.maintainers; [ rstacruz ];
  #   url = "https://github.com/rstacruz/vim-closer";
  # };
in
{
  imports = [
    # For Home Manager
    nixvim.homeModules.nixvim
    ./nixvim/plugins.nix
    ./nixvim/keymaps.nix
    # For NixOS
    # nixvim.nixosModules.nixvim
    # ./nixvim/vim-closer.nix
    # For nix-darwin
    # nixvim.nixDarwinModules.nixvim
  ];

  options.nixvim = {
    theme = pkgs.lib.mkOption {
      type = pkgs.lib.types.enum [
        "tokyonight"
        "tokyonight-moon"
        "catppuccin"
        "catppuccin-frappe"
        "catppuccin-latte"
        "nightfox"
        "dawnfox"
        "rose-pine"
        "rose-pine-moon"
        "rose-pine-dawn"
        "kanagawa"
        "dracula"
        "oxocarbon"
        "melange"
        "gruvbox"
        "gruvbox-material"
        "nord"
        "default"
        "vague"
      ];
      default = "tokyonight";
      description = "Theme for Nixvim.";
    };
  };
  config = {
    programs.nixvim.enable = true;

    programs.nixvim = {
      colorschemes.tokyonight.enable = true;
      colorschemes.catppuccin.enable = true;
      colorschemes.nightfox.enable = true;
      colorschemes.rose-pine.enable = true;
      colorschemes.rose-pine.settings.styles.italic = false; # not attractive IMO

      colorschemes.kanagawa.enable = true;
      colorschemes.dracula.enable = true;
      colorschemes.oxocarbon.enable = true;
      colorschemes.melange.enable = true;
      colorschemes.gruvbox.enable = true;
      colorschemes.gruvbox-material.enable = true;
      colorschemes.nord.enable = true;
      colorschemes.vague.enable = true;
      colorscheme = lib.mkForce config.nixvim.theme;

      extraConfigLua = ''
        vim.cmd("highlight! link SignColumn Normal")
        vim.api.nvim_create_autocmd('BufEnter', {
          pattern = {'*.md'},
          group = group,
          command = 'setlocal wrap'
        })
        vim.api.nvim_create_autocmd('BufEnter', {
          pattern = {'*.md', '*.nix', '*.env', '.envrc'},
          group = group,
          command = ':Copilot disable'
        })

        vim.api.nvim_create_autocmd('BufLeave', {
          pattern = {'*.md', '*.nix', '*.env', '.envrc'},
          group = group,
          command = ':Copilot enable'
        })
      '';

      opts = {
        number = true;
        relativenumber = true;

        tabstop = 2;
        softtabstop = 2;
        shiftwidth = 2;
        expandtab = true;

        smartindent = true;

        wrap = false;

        # Backup/Undo settings
        swapfile = false;
        backup = false;
        undodir = "${homeDir}/.vim/undodir";
        undofile = true;

        hlsearch = false;
        incsearch = true;

        termguicolors = true;

        # keep the cursor centered
        scrolloff = 999;
        signcolumn = "yes";

        isfname.append = [ "@-@" ];

        updatetime = 50;

        colorcolumn = "80";
      };

      globals = {
        netrw_bufsettings = "noma nomod nu rnu nobl nowrap ro";
        mapleader = " ";
      };

    };
  };
}
