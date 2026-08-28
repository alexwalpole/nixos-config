{
  pkgs,
  lib,
  ...
}:
{

  programs.nixvim = {
    keymaps = [
      {
        key = "<leader>db";
        action = ":DapToggleBreakpoint";
        mode = "n";
      }
      {
        key = "<leader>dc";
        action = ":DapContinue";
        mode = "n";
      }
      {
        key = "<leader>di";
        action = ":DapStepInto";
        mode = "n";
      }

      {
        key = "<leader>do";
        action = ":DapStepOver";
        mode = "n";
      }

      {
        key = "<leader>dO";
        action = ":DapStepOut";
        mode = "n";
      }
      {
        key = "<leader>dr";
        action = ":DapRestartFrame";
        mode = "n";
      }
      {
        key = "<leader>dl";
        action = ":DapRunLast";
        mode = "n";
      }
      {
        key = "<leader>du";
        action = ":DapUp";
        mode = "n";
      }
      {
        key = "<leader>dd";
        action = ":DapDown";
        mode = "n";
      }
      {
        key = "<leader>dt";
        action = ":DapTerminate";
        mode = "n";
      }
    ];
    plugins = {

      neotest.enable = true;
      dap-virtual-text.enable = true;
      dap-ui.enable = true;
      dap.enable = true;
      dap.adapters.servers = {
        "pwa-node" = {
          host = "localhost";
          port = "\${port}";
          executable = {
            command = "node";
            args = [
              "${pkgs.vscode-js-debug}/lib/node_modules/js-debug/dist/src/dapDebugServer.js"
              "\${port}"
            ];
          };
        };
      };
      dap.luaConfig.post = ''
        local dap = require "dap"
        local dapui = require "dapui"

        for _, language in ipairs { "typescript" , "javascript" } do
          dap.configurations[language] = {
            {
              type = "pwa-node",
              request = "attach",
              name = "Attach",
              sourceMaps = true,
              processId = require("dap.utils").pick_process,
              cwd = "''${workspaceFolder}",
            },
            {
              type = "pwa-node",
              request = "launch",
              name = "Debug e2e test file",
              sourceMaps = true,
              program = "''${workspaceFolder}/node_modules/jest/bin/jest",
              args = { "--runInBand", "--config", "''${workspaceFolder}/jest-e2e.json", "''${file}" },
              cwd = "''${workspaceFolder}",
              console = "integratedTerminal",
              env = {
                NODE_ENV = "test",
              },
            },
          }
        end
        dap.listeners.before.attach.dapui_config = function()
          dapui.open()
        end
        dap.listeners.before.launch.dapui_config = function()
          dapui.open()
        end
        dap.listeners.before.event_terminated.dapui_config = function()
          dapui.close()
        end
        dap.listeners.before.event_exited.dapui_config = function()
          dapui.close()
        end
      '';
    };
  };
}
