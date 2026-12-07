return {
	"stevearc/conform.nvim",
	cmd = { "ConformInfo" },
	keys = {
		{
			"<leader>cf",
			function()
				if vim.api.nvim_get_mode().mode == "\22" then
					vim.notify("Use a characterwise or linewise selection to format", vim.log.levels.WARN)
					return
				end
				require("conform").format({ async = true })
			end,
			mode = { "n", "x" },
			desc = "Conform: Format buffer or selection",
		},
	},
	opts = {
		default_format_opts = { lsp_format = "fallback" },

		formatters_by_ft = {
			lua = { "stylua" },
			python = { "black" },
			c = { "clang-format" },
			cpp = { "clang-format" },
			rust = { "rustfmt" },
			haskell = { "ormolu" },
			sh = { "shfmt" },
			bash = { "shfmt" },
			zsh = { "shfmt" },
			json = { "prettier" },
			yaml = { "prettier" },
			markdown = { "prettier" },
		},
		formatters = {
			shfmt = { append_args = { "-i", "2" } },
		},
		notify_on_error = true,
		log_level = vim.log.levels.ERROR,
	},
	init = function()
		vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
	end,
}
