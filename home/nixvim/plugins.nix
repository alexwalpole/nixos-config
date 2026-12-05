{
  lib,
  ...
}:
{
  imports = [
    ./plugins/harpoon.nix
    ./plugins/lsp.nix
    ./plugins/fugitive.nix
    ./plugins/snacks.nix
    ./plugins/undotree.nix
    ./plugins/gitblame.nix
    ./plugins/treesitter.nix
    ./plugins/cmp.nix
    ./plugins/lualine.nix
    ./plugins/dap.nix
    ./plugins/gitsigns.nix
    ./plugins/copilot.nix
    ./plugins/trouble.nix
    ./plugins/no-neck-pain.nix
  ];

  programs.nixvim = {
    opts = {
      spell = true;
      spelllang = [ "en" ];
    };

    plugins = {
      web-devicons.enable = true;
      # vim-closer.enable = true;
      vim-surround.enable = true;
      debugprint.enable = true;
      abolish.enable = true;
      octo.enable = true;
      trouble.enable = true;
      # TODO: vim.keymap.set('i', '<C-l>', '<Plug>(copilot-accept-word)')
      vim-dadbod-ui.enable = false;
    };
    nixpkgs.config.allowUnfreePredicate =
      pkg:
      builtins.elem (lib.getName pkg) [
        "copilot.vim"
      ];
  };
}
