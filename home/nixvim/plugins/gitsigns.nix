{

  programs.nixvim = {
    keymaps = [
      {

        mode = "n";
        key = "[c";
        action.__raw = ''
          function()
            vim.cmd.Gitsigns("prev_hunk")
          end
        '';
      }
      {

        mode = "n";
        key = "]c";
        action.__raw = ''
          function()
            vim.cmd.Gitsigns("next_hunk")
          end
        '';
      }
    ];

    plugins = {
      gitsigns.enable = true;
    };
  };
}
