vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.ruby_host_prog = "/nix/store/l35c62s4plii26fyixn2d4zc3rhamnck-neovim-ruby-env/bin/neovim-ruby-host"
vim.g.python3_host_prog = "/nix/store/92xnyl4i67v7hqy5zd56x9qlzpw8vsmx-nvim-host-python3-3.13.17-env/bin/nvim-python3"
-- Nixvim's internal module table
-- Can be used to share code throughout init.lua
local _M = {}

-- Set up globals {{{
do
    local nixvim_globals = {
        copilot_node_command = "/nix/store/id0zg9wx26z88apwg2sbr77lilkvbcxa-nodejs-22.23.4/bin/node",
        mapleader = " ",
        netrw_bufsettings = "noma nomod nu rnu nobl nowrap ro",
    }

    for k, v in pairs(nixvim_globals) do
        vim.g[k] = v
    end
end
-- }}}

-- Set up options {{{
do
    local nixvim_options = {
        backup = false,
        colorcolumn = "80",
        completeopt = "menu,menuone,noselect",
        expandtab = true,
        hlsearch = false,
        incsearch = true,
        isfname = { append = { "@-@" } },
        number = true,
        relativenumber = true,
        scrolloff = 999,
        shiftwidth = 2,
        signcolumn = "yes",
        smartindent = true,
        softtabstop = 2,
        spell = true,
        spelllang = { "en" },
        swapfile = false,
        tabstop = 2,
        termguicolors = true,
        undodir = "/home/alexwalpole/.vim/undodir",
        undofile = true,
        updatetime = 50,
        wrap = false,
    }

    for k, v in pairs(nixvim_options) do
        vim.opt[k] = v
    end
end
-- }}}

require("vague").setup({})

require("tokyonight").setup({})

require("rose-pine").setup({ styles = { italic = false } })

require("nightfox").setup({})

require("kanagawa").setup({})

require("gruvbox").setup({})

require("catppuccin").setup({})

vim.cmd([[let $BAT_THEME = 'rose-pine'

colorscheme rose-pine
]])
require("nvim-web-devicons").setup({})

vim.opt.shortmess:append("c")

local cmp = require("cmp")
cmp.setup({
    formatting = {
        fields = { "abbr", "icon", "kind", "menu" },
        format = require("lspkind").cmp_format({
            maxwidth = {
                -- prevent the popup from showing more than provided characters (e.g 50 will not show more than 50 characters)
                -- can also be a function to dynamically calculate max width such as
                -- menu = function() return math.floor(0.45 * vim.o.columns) end,
                menu = 50, -- leading text (labelDetails)
                abbr = 50, -- actual suggestion item
            },
            -- for some reason i am getting duplicated symbols, so if i set the mode to 'text', then i get a symbol and text..
            mode = "text",
            ellipsis_char = "...", -- when popup menu exceed maxwidth, the truncated part would show ellipsis_char instead (must define maxwidth first)
            show_labelDetails = false, -- show labelDetails in menu. Disabled by default

            -- The function below will be called before any actual modifications from lspkind
            -- so that you can provide more controls on popup customization. (See [30](https://github.com/onsails/lspkind-nvim/pull/30))
            before = function(entry, vim_item)
                -- ...
                return vim_item
            end,
        }),
    },
    mapping = {
        ["<C-n>"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Insert }),
        ["<C-p>"] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Insert }),
        ["<C-y>"] = cmp.mapping(
            cmp.mapping.confirm({
                behavior = cmp.ConfirmBehavior.Insert,
                select = true,
            }),
            { "i", "c" }
        ),
    },
    snippet = {
        expand = function(args)
            require("luasnip").lsp_expand(args.body)
        end,
    },
    sources = { { name = "nvim_lsp" }, { name = "luasnip" }, { name = "path" }, { name = "buffer" } },
})

require("trouble").setup({ modes = { diagnostics = { win = { wo = { wrap = true } } } } })

require("treesitter-context").setup({
    enable = true,
    line_numbers = true,
    max_lines = 2,
    min_window_height = 0,
    mode = "cursor",
    multiline_threshold = 1,
    multiwindow = false,
    on_attach = nil,
    trim_scope = "outer",
    zindex = 20,
})

-- Create autogroup for treesitter autocmds
local augroup = vim.api.nvim_create_augroup("nixvim_treesitter", { clear = true })

-- Detect nvim-treesitter API
local has_configs_module = pcall(require, "nvim-treesitter.configs")

if has_configs_module then
    require("nvim-treesitter.configs").setup({ highlight = { enable = true } })
else
    require("nvim-treesitter").setup({ highlight = { enable = true } })

    -- Enable features via autocommands for modern nvim-treesitter
    local disabled_highlight = {}

    vim.api.nvim_create_autocmd("FileType", {
        group = augroup,
        pattern = "*",
        callback = function(args)
            local filetype = vim.bo[args.buf].filetype
            local lang = vim.treesitter.language.get_lang(filetype) or filetype
            local start_highlight = true

            for _, disabled in ipairs(disabled_highlight) do
                if disabled == lang or disabled == filetype then
                    start_highlight = false
                    break
                end
            end

            if start_highlight then
                pcall(vim.treesitter.start, args.buf, lang)
            end
        end,
    })
end

require("telescope").setup({})

local __telescopeExtensions = {}
for i, extension in ipairs(__telescopeExtensions) do
    require("telescope").load_extension(extension)
end

require("snacks").setup({
    bigfile = { enabled = true },
    dashboard = {
        preset = {
            header = "██╗  ██╗███████╗██╗   ██╗██╗   ██╗██╗   ██╗██╗   ██╗██╗   ██╗\n██║  ██║██╔════╝╚██╗ ██╔╝╚██╗ ██╔╝╚██╗ ██╔╝╚██╗ ██╔╝╚██╗ ██╔╝\n███████║█████╗   ╚████╔╝  ╚████╔╝  ╚████╔╝  ╚████╔╝  ╚████╔╝ \n██╔══██║██╔══╝    ╚██╔╝    ╚██╔╝    ╚██╔╝    ╚██╔╝    ╚██╔╝  \n██║  ██║███████╗   ██║      ██║      ██║      ██║      ██║   \n╚═╝  ╚═╝╚══════╝   ╚═╝      ╚═╝      ╚═╝      ╚═╝      ╚═╝   \n",
        },
        sections = {
            { section = "header" },
            { cwd = true, icon = " ", indent = 2, padding = 1, section = "recent_files", title = "Recent Files" },
        },
    },
    explorer = { enabled = true, replace_netrw = true },
    indent = { enabled = true },
    notify = { enabled = true },
    picker = {
        exclude = { ".agents", ".claude" },
        formatters = { file = { min_width = 1000 } },
        sources = {
            explorer = {
                layout = { auto_hide = { "input" }, layout = { width = 0.3 } },
                win = { list = { wo = { number = true, relativenumber = true } } },
            },
        },
        ui_select = true,
    },
    rename = { enabled = true },
})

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

require("octo").setup({})

require("no-neck-pain").setup({})

require("neotest").setup({})

require("luasnip").config.setup({ history = false, update_events = { "TextChanged", "TextChangedI" } })

require("luasnip.loaders.from_vscode").lazy_load({})

local ls = require("luasnip")

vim.keymap.set({ "i", "s" }, "<c-j>", function()
    if ls.expand_or_jumpable() then
        ls.expand_or_jump()
    end
end, { silent = true })
vim.keymap.set({ "i", "s" }, "<c-k>", function()
    if ls.jumpable(-1) then
        ls.jump(-1)
    end
end, { silent = true })

require("lualine").setup({
    sections = { lualine_b = { "diff", "diagnostics" }, lualine_c = { { "filename", path = 1 } } },
})

require("harpoon"):setup({ settings = { save_on_toggle = true, sync_on_ui_close = false } })

require("gitsigns").setup({})

require("gitblame").setup({ enabled = false })

require("debugprint").setup({})

require("nvim-dap-virtual-text").setup({})

require("dapui").setup({})

require("dap").adapters = {
    ["pwa-node"] = {
        executable = {
            args = {
                "/nix/store/4qmphrhgavgfy7va72qrxdvb2lkc3j6q-vscode-js-debug-1.117.0/lib/node_modules/js-debug/dist/src/dapDebugServer.js",
                "${port}",
            },
            command = "node",
        },
        host = "localhost",
        port = "${port}",
        type = "server",
    },
}

local dap = require("dap")
local dapui = require("dapui")

for _, language in ipairs({ "typescript", "javascript" }) do
    dap.configurations[language] = {
        {
            type = "pwa-node",
            request = "attach",
            name = "Attach",
            sourceMaps = true,
            processId = require("dap.utils").pick_process,
            cwd = "${workspaceFolder}",
        },
        {
            type = "pwa-node",
            request = "launch",
            name = "Debug e2e test file",
            sourceMaps = true,
            program = "${workspaceFolder}/node_modules/jest/bin/jest",
            args = { "--runInBand", "--config", "${workspaceFolder}/jest-e2e.json", "${file}" },
            cwd = "${workspaceFolder}",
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

local function __nixvim_lsp_on_attach(client, bufnr, event) end

vim.lsp.handlers["client/registerCapability"] = (function(overridden)
    return function(err, res, ctx, ...)
        local result = overridden(err, res, ctx, ...)
        local client = vim.lsp.get_client_by_id(ctx.client_id)
        if client == nil then
            return result
        end

        for bufnr, _ in pairs(client.attached_buffers) do
            __nixvim_lsp_on_attach(client, bufnr, {
                buf = bufnr,
                data = {
                    client_id = client.id,
                },
            })
        end

        return result
    end
end)(vim.lsp.handlers["client/registerCapability"])

-- Set up keybinds {{{
do
    local __nixvim_binds = {
        {
            action = '<cmd>cexpr system("git --no-pager diff main...HEAD -U0 | awk \'/^\\\\+\\\\+\\\\+ b\\\\// { sub(/^\\\\+\\\\+\\\\+ b\\\\//,\\"\\"); file=$0 } /^@@/ {split($3,a,\\",\\"); line=a[1]+0 } /^\\\\+/ && !/^\\\\+\\\\+\\\\+/ { if (tolower($0) ~ /todo/) print file \\":\\" line \\": \\" substr($0,2); line++ }\'")<cr>',
            key = "<leader>ct",
            mode = "n",
            options = { desc = "TODOs added since main (quickfix)" },
        },
        { action = ":m '>+1<CR>gv=gv", key = "J", mode = "v", options = { desc = "Move visual block down" } },
        { action = ":m '<-2<CR>gv=gv", key = "K", mode = "v", options = { desc = "Move visual block up" } },
        { action = "mzJ`z", key = "J", mode = "n", options = { desc = "Join lines, keep cursor position" } },
        { action = "<C-d>zz", key = "<C-d>", mode = "n", options = { desc = "Scroll half-page down (center)" } },
        { action = "<C-u>zz", key = "<C-u>", mode = "n", options = { desc = "Scroll half-page up (center)" } },
        { action = "nzzzv", key = "n", mode = "n", options = { desc = "Next search match (center)" } },
        { action = "Nzzzv", key = "N", mode = "n", options = { desc = "Previous search match (center)" } },
        { action = '"_dP', key = "<leader>p", mode = "x", options = { desc = "Paste without replacing clipboard" } },
        {
            action = ":put<CR>",
            key = "<leader>P",
            mode = "n",
            options = { desc = "Paste below as new line", silent = true },
        },
        { action = '"+y', key = "<leader>y", mode = "n", options = { desc = "Yank to system clipboard" } },
        { action = '"+y', key = "<leader>y", mode = "v", options = { desc = "Yank selection to system clipboard" } },
        { action = '"+Y', key = "<leader>Y", mode = "n", options = { desc = "Yank line to system clipboard" } },
        { action = '"_d', key = "<leader>d", mode = "n", options = { desc = "Delete (black hole register)" } },
        {
            action = '"_d',
            key = "<leader>d",
            mode = "v",
            options = { desc = "Delete selection (black hole register)" },
        },
        { action = "<nop>", key = "Q", mode = "n", options = { desc = "Do nothing (Disable Ex Mode)" } },
        {
            action = "<cmd>lua vim.lsp.buf.format()<CR>",
            key = "<leader>f",
            mode = "n",
            options = { desc = "Format document (LSP)" },
        },
        {
            action = ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>",
            key = "<leader>s",
            mode = "n",
            options = { desc = "Substitute word under cursor" },
        },
        {
            action = function()
                local register = '"'
                vim.fn.setreg(register, "")
                -- vim.cmd('silent! g//y A')
                -- we have the [[]] as a way to define string literal, easier for
                -- writing vimscript in lua
                -- "a" arg is for append
                vim.cmd([[silent! %s//\=setreg(']] .. register .. [[', submatch(0)."\n", "a")/ng]])
            end,
            key = "<leader>ym",
            mode = "n",
            options = { desc = "Copies matches to default register" },
        },
        {
            action = function()
                local filepath = vim.fn.expand("%:.")
                vim.fn.setreg("+", filepath)
            end,
            key = "<leader>yf",
            mode = "n",
            options = { desc = "yank relative file path to system clipboard" },
        },
        { action = "<C-w>h", key = "<C-h>", mode = "n", options = { noremap = true, silent = true } },
        { action = "<C-w>j", key = "<C-j>", mode = "n", options = { noremap = true, silent = true } },
        { action = "<C-w>k", key = "<C-k>", mode = "n", options = { noremap = true, silent = true } },
        { action = "<C-w>l", key = "<C-l>", mode = "n", options = { noremap = true, silent = true } },
        {
            action = ":keepjumps normal! }<CR>",
            key = "}",
            mode = "n",
            options = { desc = "Don't add paragraph jump forward to jumplist", silent = true },
        },
        {
            action = ":keepjumps normal! {<CR>",
            key = "{",
            mode = "n",
            options = { desc = "Don't add paragraph jump backward to jumplist", silent = true },
        },
        {
            action = "<cmd>lua vim.diagnostic.jump({ count = -1, severity = vim.diagnostic.severity.ERROR })<CR>",
            key = "[e",
            mode = "n",
            options = { desc = "Jump to previous error", silent = true },
        },
        {
            action = "<cmd>lua vim.diagnostic.jump({ count = 1, severity = vim.diagnostic.severity.ERROR })<CR>",
            key = "]e",
            mode = "n",
            options = { desc = "Jump to next error", silent = true },
        },
        {
            action = ":resize<CR>",
            key = "<leader>rs",
            mode = "n",
            options = { desc = "resize current buffer to fit window", silent = true },
        },
        { action = "<Nop>", key = "<S-Right>", mode = "n", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<S-Right>", mode = "i", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<S-Right>", mode = "v", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<S-Right>", mode = "c", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<S-Down>", mode = "n", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<S-Down>", mode = "i", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<S-Down>", mode = "v", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<S-Down>", mode = "c", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<S-Left>", mode = "n", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<S-Left>", mode = "i", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<S-Left>", mode = "v", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<S-Left>", mode = "c", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<S-Up>", mode = "n", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<S-Up>", mode = "i", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<S-Up>", mode = "v", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<S-Up>", mode = "c", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Right>", mode = "n", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Right>", mode = "i", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Right>", mode = "v", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Right>", mode = "c", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Down>", mode = "n", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Down>", mode = "i", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Down>", mode = "v", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Down>", mode = "c", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Left>", mode = "n", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Left>", mode = "i", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Left>", mode = "v", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Left>", mode = "c", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Up>", mode = "n", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Up>", mode = "i", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Up>", mode = "v", options = { desc = "Disables arrow key" } },
        { action = "<Nop>", key = "<Up>", mode = "c", options = { desc = "Disables arrow key" } },
        {
            action = function()
                require("harpoon"):list():add()
            end,
            key = "<leader>a",
            mode = "n",
            options = { desc = "Add to harpoon" },
        },
        {
            action = function()
                require("harpoon").ui:toggle_quick_menu(require("harpoon"):list())
            end,
            key = "<C-e>",
            mode = "n",
        },
        {
            action = function()
                require("harpoon"):list():select(1)
            end,
            key = "<leader>1",
            mode = "n",
            options = { desc = "Harpoon Select File 1" },
        },
        {
            action = function()
                require("harpoon"):list():select(2)
            end,
            key = "<leader>2",
            mode = "n",
            options = { desc = "Harpoon Select File 2" },
        },
        {
            action = function()
                require("harpoon"):list():select(3)
            end,
            key = "<leader>3",
            mode = "n",
            options = { desc = "Harpoon Select File 3" },
        },
        {
            action = function()
                require("harpoon"):list():select(4)
            end,
            key = "<leader>4",
            mode = "n",
            options = { desc = "Harpoon Select File 4" },
        },
        {
            action = function()
                require("harpoon"):list():select(5)
            end,
            key = "<leader>5",
            mode = "n",
            options = { desc = "Harpoon Select File 5" },
        },
        {
            action = function()
                require("harpoon"):list():select(6)
            end,
            key = "<leader>6",
            mode = "n",
            options = { desc = "Harpoon Select File 6" },
        },
        {
            action = function()
                require("harpoon"):list():select(7)
            end,
            key = "<leader>7",
            mode = "n",
            options = { desc = "Harpoon Select File 7" },
        },
        {
            action = function()
                require("harpoon"):list():prev()
            end,
            key = "<C-S-P>",
            mode = "n",
            options = { desc = "Harpoon Previous File" },
        },
        {
            action = function()
                require("harpoon"):list():next()
            end,
            key = "<C-S-N>",
            mode = "n",
            options = { desc = "Harpoon Next File" },
        },
        {
            action = function()
                local cmdId
                cmdId = vim.api.nvim_create_autocmd({ "CmdlineEnter" }, {
                    callback = function()
                        local key = vim.api.nvim_replace_termcodes("<C-f>", true, false, true)
                        vim.api.nvim_feedkeys(key, "c", false)
                        vim.api.nvim_feedkeys("0", "n", false)
                        -- autocmd was triggered and so we can remove the ID and return true to delete the autocmd
                        cmdId = nil
                        return true
                    end,
                })
                vim.lsp.buf.rename()
                -- if LPS couldn't trigger rename on the symbol, clear the autocmd
                vim.defer_fn(function()
                    -- the cmdId is not nil only if the LSP failed to rename
                    if cmdId then
                        vim.api.nvim_del_autocmd(cmdId)
                    end
                end, 500)
            end,
            key = "<leader>r",
            mode = "n",
            options = { desc = "Rename symbol" },
        },
        {
            action = function()
                vim.lsp.buf.code_action({ context = { only = { "source" } } })
            end,
            key = "<leader>ca",
            mode = "n",
            options = { desc = "Code action source" },
        },
        {
            action = "<cmd>lua vim.lsp.buf.definition()<CR>",
            key = "gd",
            mode = "n",
            options = { desc = "Go to definition" },
        },
        { action = vim.cmd.Git, key = "<leader>gs", mode = "n" },
        {
            action = function()
                require("snacks").picker.smart()
            end,
            key = "<leader>pf",
            mode = "n",
        },
        {
            action = function()
                require("snacks").picker.git_files({ cmd_args = { "--", ":(exclude).agents/" } })
            end,
            key = "<C-p>",
            mode = "n",
            options = { desc = "Snacks git files" },
        },
        {
            action = function()
                require("snacks").picker.grep()
            end,
            key = "<leader>ps",
            mode = "n",
            options = { desc = "Snacks Grep string" },
        },
        {
            action = function()
                require("snacks").picker.lsp_references()
            end,
            key = "<leader>fr",
            mode = "n",
            options = { desc = "Snacks LSP references" },
        },
        {
            action = function()
                require("snacks").explorer()
            end,
            key = "<leader>pv",
            mode = "n",
            options = { desc = "Open Explorer" },
        },
        {
            action = function()
                vim.cmd.UndotreeToggle()
                vim.cmd.UndotreeFocus()
            end,
            key = "<leader>u",
            mode = "n",
        },
        { action = ":DapToggleBreakpoint", key = "<leader>db", mode = "n" },
        { action = ":DapContinue", key = "<leader>dc", mode = "n" },
        { action = ":DapStepInto", key = "<leader>di", mode = "n" },
        { action = ":DapStepOver", key = "<leader>do", mode = "n" },
        { action = ":DapStepOut", key = "<leader>dO", mode = "n" },
        { action = ":DapRestartFrame", key = "<leader>dr", mode = "n" },
        { action = ":DapRunLast", key = "<leader>dl", mode = "n" },
        { action = ":DapUp", key = "<leader>du", mode = "n" },
        { action = ":DapDown", key = "<leader>dd", mode = "n" },
        { action = ":DapTerminate", key = "<leader>dt", mode = "n" },
        {
            action = function()
                vim.cmd.Gitsigns("prev_hunk", { target = "all" })
            end,
            key = "[c",
            mode = "n",
        },
        {
            action = function()
                vim.cmd.Gitsigns("next_hunk", { target = "all" })
            end,
            key = "]c",
            mode = "n",
        },
        {
            action = function()
                vim.cmd.Copilot("enable")
            end,
            key = "<leader>ce",
            mode = "n",
        },
        {
            action = function()
                vim.cmd.Copilot("disable")
            end,
            key = "<leader>cd",
            mode = "n",
        },
        {
            action = "<cmd>Trouble diagnostics toggle<cr>",
            key = "<leader>xx",
            mode = "n",
            options = { desc = "Toggle tr diagnostics" },
        },
        {
            action = "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
            key = "<leader>xX",
            mode = "n",
            options = { desc = "Toggle tr diagnostics for buffer" },
        },
        { action = ":NoNeckPain<CR>", key = "<leader>np", mode = "n" },
    }
    for i, map in ipairs(__nixvim_binds) do
        vim.keymap.set(map.mode, map.key, map.action, map.options)
    end
end
-- }}}

do
    local cmds = {
        OpenExplorer = { command = "lua require('snacks').explorer()" },
        SnacksDiagnosticsPicker = { command = "lua require('snacks').picker.diagnostics()" },
        SnacksRecentPicker = { command = "lua require('snacks').picker.recent()" },
        SnacksResumePicker = { command = "lua require('snacks').picker.resume()" },
        SnacksSearchHistory = { command = "lua require('snacks').picker.search_history()" },
    }
    for name, cmd in pairs(cmds) do
        vim.api.nvim_create_user_command(name, cmd.command, cmd.options or {})
    end
end

-- LSP {{{
do
    local eslint_base_on_attach = vim.lsp.config.eslint.on_attach

    local __lspCapabilities = function()
        local capabilities = vim.lsp.protocol.make_client_capabilities()

        capabilities = vim.tbl_deep_extend("force", capabilities, require("cmp_nvim_lsp").default_capabilities())

        return capabilities
    end

    local __setup = { capabilities = __lspCapabilities() }

    local __wrapConfig = function(cfg)
        if cfg == nil then
            cfg = __setup
        else
            cfg = vim.tbl_extend("keep", cfg, __setup)
        end
        return cfg
    end

    vim.lsp.config(
        "eslint",
        __wrapConfig({
            on_attach = function(client, bufnr)
                eslint_base_on_attach(client, bufnr)
                vim.api.nvim_create_autocmd("BufWritePre", {
                    buffer = bufnr,
                    command = "LspEslintFixAll",
                })
            end,
        })
    )
    vim.lsp.enable("eslint")
    vim.lsp.config("fish_lsp", __wrapConfig({}))
    vim.lsp.enable("fish_lsp")
    vim.lsp.config("lua_ls", __wrapConfig({}))
    vim.lsp.enable("lua_ls")
    vim.lsp.config("nixd", __wrapConfig({}))
    vim.lsp.enable("nixd")
    vim.lsp.config("rust_analyzer", __wrapConfig({}))
    vim.lsp.enable("rust_analyzer")
    vim.lsp.config("sqls", __wrapConfig({}))
    vim.lsp.enable("sqls")
    vim.lsp.config(
        "ts_ls",
        __wrapConfig({
            filetypes = {
                "javascript",
                "javascriptreact",
                "javascript.jsx",
                "typescript",
                "typescriptreact",
                "typescript.tsx",
            },
            init_options = { preferences = { maximumHoverLength = 99999 } },
            on_attach = function(client, bufnr)
                client.server_capabilities.documentFormattingProvider = false
                client.server_capabilities.documentRangeFormattingProvider = false
            end,
            settings = { completions = { completeFunctionCalls = true } },
        })
    )
    vim.lsp.enable("ts_ls")
end
-- }}}

vim.cmd("highlight! link SignColumn Normal")
vim.api.nvim_create_autocmd("BufEnter", {
    pattern = { "*.md" },
    group = group,
    command = "setlocal wrap",
})
vim.api.nvim_create_autocmd("BufEnter", {
    pattern = { "*.md", "*.nix", "*.env", ".envrc" },
    group = group,
    command = ":Copilot disable",
})

vim.api.nvim_create_autocmd("BufLeave", {
    pattern = { "*.md", "*.nix", "*.env", ".envrc" },
    group = group,
    command = ":Copilot enable",
})

-- Set up autogroups {{
do
    local __nixvim_autogroups = { nixvim_binds_LspAttach = { clear = true }, nixvim_lsp_on_attach = { clear = false } }

    for group_name, options in pairs(__nixvim_autogroups) do
        vim.api.nvim_create_augroup(group_name, options)
    end
end
-- }}
-- Set up autocommands {{
do
    local __nixvim_autocommands = {
        {
            callback = function(event)
                do
                    -- client and bufnr are supplied to the builtin `on_attach` callback,
                    -- so make them available in scope for our global `onAttach` impl
                    local client = vim.lsp.get_client_by_id(event.data.client_id)
                    if client == nil then
                        return
                    end

                    __nixvim_lsp_on_attach(client, event.buf, event)
                end
            end,
            desc = "Run LSP onAttach",
            event = "LspAttach",
            group = "nixvim_lsp_on_attach",
        },
        {
            callback = function(args)
                do
                    local __nixvim_binds = {}

                    for i, map in ipairs(__nixvim_binds) do
                        local options = vim.tbl_extend("keep", map.options or {}, { buffer = args.buf })
                        vim.keymap.set(map.mode, map.key, map.action, options)
                    end
                end
            end,
            desc = "Load keymaps for LspAttach",
            event = "LspAttach",
            group = "nixvim_binds_LspAttach",
        },
    }

    for _, autocmd in ipairs(__nixvim_autocommands) do
        vim.api.nvim_create_autocmd(autocmd.event, {
            group = autocmd.group,
            pattern = autocmd.pattern,
            buffer = autocmd.buffer,
            desc = autocmd.desc,
            callback = autocmd.callback,
            command = autocmd.command,
            once = autocmd.once,
            nested = autocmd.nested,
        })
    end
end
-- }}
