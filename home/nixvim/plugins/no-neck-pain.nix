{
  programs.nixvim = {
    keymaps = [
      {
        mode = "n";
        key = "<leader>np";
        action = ":NoNeckPain<CR>";
      }
    ];

    plugins.no-neck-pain.enable = true;
  };
}
