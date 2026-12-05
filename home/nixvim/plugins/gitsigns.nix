{

  programs.nixvim = {
    keymaps = [
      {

        mode = "n";
        key = "[c";
        action.__raw = ''
          function()
            vim.cmd.Gitsigns("prev_hunk", { target = 'all' })
          end
        '';
      }
      {

        mode = "n";
        key = "]c";
        action.__raw = ''
          function()
            vim.cmd.Gitsigns("next_hunk", { target = 'all' })
          end
        '';
      }
    ];

    plugins = {
      gitsigns.enable = true;
    };
  };
}
