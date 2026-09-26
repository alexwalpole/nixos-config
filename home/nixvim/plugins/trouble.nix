{
  programs.nixvim = {
    keymaps = [
      {
        mode = "n";
        key = "<leader>xx";
        action = "<cmd>Trouble diagnostics toggle<cr>";
        options.desc = "Toggle tr diagnostics";
      }
      {
        mode = "n";
        key = "<leader>xX";
        action = "<cmd>Trouble diagnostics toggle filter.buf=0<cr>";
        options.desc = "Toggle tr diagnostics for buffer";
      }
    ];

    plugins.trouble = {
      enable = true;
      settings = {
        modes = {
          diagnostics = {
            win = {
              wo = {
                wrap = true;
              };
            };
          };
        };
      };
    };

  };
}
