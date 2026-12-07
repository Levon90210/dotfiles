return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			local group = vim.api.nvim_create_augroup("plugins_treesitter_start", { clear = true })

			require("nvim-treesitter").install({
				"c",
				"cpp",
				"haskell",
				"lua",
				"markdown",
				"markdown_inline",
				"python",
				"rust",
			})

			vim.api.nvim_create_autocmd("FileType", {
				group = group,
				pattern = { "c", "cpp", "lua", "rust", "python", "haskell", "markdown" },
				callback = function(event)
					if vim.treesitter.get_parser(event.buf) then
						vim.treesitter.start(event.buf)
					end
				end,
			})
		end,
	},
	{
		"kylechui/nvim-surround",
		version = "^4.0.0",
		event = "VeryLazy",
		opts = {},
	},
}
