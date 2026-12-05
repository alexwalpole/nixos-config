#    -- find
#    { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
#    { "<leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find Config File" },
#    { "<leader>ff", function() Snacks.picker.files() end, desc = "Find Files" },
#    { "<leader>fg", function() Snacks.picker.git_files() end, desc = "Find Git Files" },
#    { "<leader>fp", function() Snacks.picker.projects() end, desc = "Projects" },
#    { "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent" },
#    -- git
#    { "<leader>gb", function() Snacks.picker.git_branches() end, desc = "Git Branches" },
#    { "<leader>gl", function() Snacks.picker.git_log() end, desc = "Git Log" },
#    { "<leader>gL", function() Snacks.picker.git_log_line() end, desc = "Git Log Line" },
#    { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Git Status" },
#    { "<leader>gS", function() Snacks.picker.git_stash() end, desc = "Git Stash" },
#    { "<leader>gd", function() Snacks.picker.git_diff() end, desc = "Git Diff (Hunks)" },
#    { "<leader>gf", function() Snacks.picker.git_log_file() end, desc = "Git Log File" },
#    -- gh
#    { "<leader>gi", function() Snacks.picker.gh_issue() end, desc = "GitHub Issues (open)" },
#    { "<leader>gI", function() Snacks.picker.gh_issue({ state = "all" }) end, desc = "GitHub Issues (all)" },
#    { "<leader>gp", function() Snacks.picker.gh_pr() end, desc = "GitHub Pull Requests (open)" },
#    { "<leader>gP", function() Snacks.picker.gh_pr({ state = "all" }) end, desc = "GitHub Pull Requests (all)" },
#    -- Grep
#    { "<leader>sb", function() Snacks.picker.lines() end, desc = "Buffer Lines" },
#    { "<leader>sB", function() Snacks.picker.grep_buffers() end, desc = "Grep Open Buffers" },
#    { "<leader>sg", function() Snacks.picker.grep() end, desc = "Grep" },
#    { "<leader>sw", function() Snacks.picker.grep_word() end, desc = "Visual selection or word", mode = { "n", "x" } },
#    -- search
#    { '<leader>s"', function() Snacks.picker.registers() end, desc = "Registers" },
#    { '<leader>s/', function() Snacks.picker.search_history() end, desc = "Search History" },
#    { "<leader>sa", function() Snacks.picker.autocmds() end, desc = "Autocmds" },
#    { "<leader>sb", function() Snacks.picker.lines() end, desc = "Buffer Lines" },
#    { "<leader>sc", function() Snacks.picker.command_history() end, desc = "Command History" },
#    { "<leader>sC", function() Snacks.picker.commands() end, desc = "Commands" },
#    { "<leader>sd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
#    { "<leader>sD", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer Diagnostics" },
#    { "<leader>sh", function() Snacks.picker.help() end, desc = "Help Pages" },
#    { "<leader>sH", function() Snacks.picker.highlights() end, desc = "Highlights" },
#    { "<leader>si", function() Snacks.picker.icons() end, desc = "Icons" },
#    { "<leader>sj", function() Snacks.picker.jumps() end, desc = "Jumps" },
#    { "<leader>sk", function() Snacks.picker.keymaps() end, desc = "Keymaps" },
#    { "<leader>sl", function() Snacks.picker.loclist() end, desc = "Location List" },
#    { "<leader>sm", function() Snacks.picker.marks() end, desc = "Marks" },
#    { "<leader>sM", function() Snacks.picker.man() end, desc = "Man Pages" },
#    { "<leader>sp", function() Snacks.picker.lazy() end, desc = "Search for Plugin Spec" },
#    { "<leader>sq", function() Snacks.picker.qflist() end, desc = "Quickfix List" },
#    { "<leader>sR", function() Snacks.picker.resume() end, desc = "Resume" },
#    { "<leader>su", function() Snacks.picker.undo() end, desc = "Undo History" },
#    { "<leader>uC", function() Snacks.picker.colorschemes() end, desc = "Colorschemes" },
{
  programs.nixvim = {
    keymaps = [
      {
        # { "<leader><space>", function() Snacks.picker.smart() end, desc = "Smart Find Files" },
        #    { "<leader>,", function() Snacks.picker.buffers() end, desc = "Buffers" },
        #    { "<leader>/", function() Snacks.picker.grep() end, desc = "Grep" },
        #    { "<leader>:", function() Snacks.picker.command_history() end, desc = "Command History" },
        #    { "<leader>n", function() Snacks.picker.notifications() end, desc = "Notification History" },
        #    { "<leader>e", function() Snacks.explorer() end, desc = "File Explorer" },
        mode = "n";
        key = "<leader>pf";
        action.__raw = "function() require('snacks').picker.smart() end";
        # action.__raw = "function() require('telescope.builtin').find_files() end";
        # options.desc = "Telescope find files";
        # do the same shortcut but using snacks

      }
      {
        mode = "n";
        key = "<C-p>";
        action.__raw = "function() require('snacks').picker.git_files({ cmd_args = { '--', ':(exclude).agents/' } }) end";
        options.desc = "Snacks git files";
      }
      {
        mode = "n";
        key = "<leader>ps";
        action.__raw = ''
          function() 
            require('snacks').picker.grep()
          end
        '';
        options.desc = "Snacks Grep string";
      }
      {
        mode = "n";
        key = "<leader>fr";
        action.__raw = "function() require('snacks').picker.lsp_references() end";
        options.desc = "Snacks LSP references";
      }
      # {
      #   mode = "n";
      #   key = "<leader>rg";
      #   action.__raw = "function() require('telescope').extensions.live_grep_args.live_grep_args() end";
      # }
      {
        mode = "n";
        key = "<leader>pv";
        # TODO use mkRaw instead
        action.__raw = "function() require('snacks').explorer() end";
        options.desc = "Open Explorer";
      }
    ];
    userCommands = {
      OpenExplorer = {
        command = "lua require('snacks').explorer()";
      };
      SnacksResumePicker = {
        command = "lua require('snacks').picker.resume()";
      };
      SnacksSearchHistory = {
        command = "lua require('snacks').picker.search_history()";
      };
      SnacksRecentPicker = {
        command = "lua require('snacks').picker.recent()";
      };
      SnacksDiagnosticsPicker = {
        command = "lua require('snacks').picker.diagnostics()";
      };
    };

    plugins.snacks = {
      enable = true;
      settings.picker.ui_select = true;
      settings.picker.formatters.file.min_width = 1000;
      settings.picker.sources.explorer.win.list.wo = {
        number = true;
        relativenumber = true;
      };
      settings.picker = {
        exclude = [
          ".agents"
          ".claude"
        ];
      };
      settings.picker.sources.explorer.layout.layout.width = 0.3;
      settings.picker.sources.explorer.layout.auto_hide = {
        # this is fucked up
        __raw = ''{ "input" }'';
      };
      # opts.picker.sources.explorer.layout.auto_hide = {"input"}
      # settings.picker.sources.explorer.layout.auto_hide = "input";
      settings.explorer.replace_netrw = true;
      settings.explorer.enabled = true;
      settings.bigfile.enabled = true;
      settings.indent.enabled = true;
      settings.notify.enabled = true;
      settings.rename.enabled = true;
      settings.dashboard = {
        # this is essentially the defaults except with { section = startup } omitted
        # as it has a dep on lazy.stats
        preset = {
          header = ''
            ██╗  ██╗███████╗██╗   ██╗██╗   ██╗██╗   ██╗██╗   ██╗██╗   ██╗
            ██║  ██║██╔════╝╚██╗ ██╔╝╚██╗ ██╔╝╚██╗ ██╔╝╚██╗ ██╔╝╚██╗ ██╔╝
            ███████║█████╗   ╚████╔╝  ╚████╔╝  ╚████╔╝  ╚████╔╝  ╚████╔╝ 
            ██╔══██║██╔══╝    ╚██╔╝    ╚██╔╝    ╚██╔╝    ╚██╔╝    ╚██╔╝  
            ██║  ██║███████╗   ██║      ██║      ██║      ██║      ██║   
            ╚═╝  ╚═╝╚══════╝   ╚═╝      ╚═╝      ╚═╝      ╚═╝      ╚═╝   
          '';
        };
        sections = [
          { section = "header"; }
          # {
          #   section = "keys";
          #   gap = 1;
          #   padding = 1;
          # }
          {
            icon = " ";
            title = "Recent Files";
            cwd = true;
            section = "recent_files";
            indent = 2;
            padding = 1;
          }
        ];
      };

      # autocmd below is AI generated
      luaConfig.post = ''
        local group = vim.api.nvim_create_augroup("CloseSnacksDashboard", { clear = true })
        vim.api.nvim_create_autocmd("BufLeave", {
          group = group,
          pattern = "*",
          callback = function(ev)
            -- Check if the buffer we are leaving is the snacks dashboard
            if vim.bo[ev.buf].filetype == "snacks_dashboard" then
              -- Use vim.schedule to defer the deletion slightly.
              -- This avoids breaking Neovim's internal window/buffer switching state.
              vim.schedule(function()
                if vim.api.nvim_buf_is_valid(ev.buf) then
                  vim.api.nvim_buf_delete(ev.buf, { force = true })
                end
              end)
            end
          end,
        })
      '';

    };

  };
}
