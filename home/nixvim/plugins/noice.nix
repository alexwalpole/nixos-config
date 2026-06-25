{
  pkgs,
  lib,
  ...
}:
{

  programs.nixvim = {
    # keymaps = {
    #   normal = {
    #     ["<leader>db"] = "DapToggleBreakpoint";
    #     ["<leader>dc"] = "DapContinue";
    #     ["<leader>di"] = "DapStepInto";
    #     ["<leader>do"] = "DapStepOver";
    #     ["<leader>dO"] = "DapStepOut";
    #     ["<leader>dr"] = "DapRestartFrame";
    #     ["<leader>dl"] = "DapRunLast";
    #     ["<leader>du"] = "DapUp";
    #     ["<leader>dd"] = "DapDown";
    #     ["<leader>dt"] = "DapTerminate";
    #   };
    # };
    plugins = {
      noice.enable = true;
      noice.settings = {
        view = "notify";
        filter = [ { event = "msg_showmode"; } ];
        cmdline.format.input = {
          icon = "hi";
        };
      };
    };
  };
}
