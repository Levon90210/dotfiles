return {
    "ibhagwan/fzf-lua",
    cmd = "FzfLua",
    dependencies = { "echasnovski/mini.icons" },
    keys = {
        -- Core Navigation
        { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "Fzf: Find Files" },
        { "<leader>fg", "<cmd>FzfLua live_grep<cr>", desc = "Fzf: Live Grep" },
        { "<leader>fb", "<cmd>FzfLua buffers<cr>", desc = "Fzf: Buffers" },
        { "<leader>fo", "<cmd>FzfLua oldfiles<cr>", desc = "Fzf: Recent Files" },
        { "<leader>fs", "<cmd>FzfLua lsp_document_symbols<cr>", desc = "Fzf: Symbols in File" },
        { "<leader>fS", "<cmd>FzfLua lsp_live_workspace_symbols<cr>", desc = "Fzf: Workspace Symbols" },
        -- Git Operations
        { "<leader>gf", "<cmd>FzfLua git_files<cr>", desc = "Fzf: Git Files" },
        { "<leader>gs", "<cmd>FzfLua git_status<cr>", desc = "Fzf: Git Status" },
        -- Advanced Pickers & Search Engineering
        { "<leader>fr", "<cmd>FzfLua resume<cr>", desc = "Fzf: Resume Last Search" },
        { "<leader>fc", "<cmd>FzfLua combine pickers=oldfiles;git_files<cr>", desc = "Fzf: Combined (Recent + Git)" },
        {
            "<leader>fw",
            function()
                require("fzf-lua").grep({ search = vim.fn.expand("<cword>") })
            end,
            desc = "Fzf: Search Word Under Cursor",
        },
    },
    opts = {
        keymap = {
            builtin = {
                ["<C-d>"] = "preview-page-down",
                ["<C-u>"] = "preview-page-up",
            },
            fzf = {
                ["ctrl-a"] = "toggle-all",
                ["ctrl-q"] = "select-all+accept",
                ["tab"] = "down",
                ["shift-tab"] = "up",
            },
        },
        files = {
            formatter = "path.filename_first",
            cmd = "rg --files --hidden -L --glob '!.git'",
        },
        buffers = {
            formatter = "path.filename_first",
        },
        grep = {
            cmd = "rg --fixed-strings --vimgrep --hidden --line-number --column --glob '!.git/' -e",
            no_esc = true,
        },
    },
}
