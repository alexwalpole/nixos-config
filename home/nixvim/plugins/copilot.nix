{
  programs.nixvim = {
    keymaps = [
      {
        mode = "n";
        key = "<leader>ce";
        action.__raw = ''
          function()
            vim.cmd.Copilot('enable')
          end
        '';
      }
      {
        mode = "n";
        key = "<leader>cd";
        action.__raw = ''
          function()
            vim.cmd.Copilot('disable')
          end
        '';
      }
    ];

    plugins.copilot-vim.enable = true;
  };
}
