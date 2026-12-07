return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		bigfile = { enabled = true },
		indent = { enabled = true, animate = { enabled = false } },
		input = { enabled = true },
		notifier = { enabled = true },
		quickfile = { enabled = true },
		scope = { enabled = true },
		statuscolumn = { enabled = true },
		words = { enabled = true },
	},
	keys = {
		{
			"<leader>,",
			function()
				Snacks.scratch()
			end,
			desc = "Snacks: Toggle scratch buffer",
		},
		{
			"<leader>S",
			function()
				Snacks.scratch.select()
			end,
			desc = "Snacks: Select scratch buffer",
		},
		{
			"<leader>bd",
			function()
				Snacks.bufdelete()
			end,
			desc = "Buffer: Delete",
		},
		{
			"<leader>gb",
			function()
				Snacks.gitbrowse()
			end,
			mode = { "n", "v" },
			desc = "Snacks: Browse in Git",
		},
		{
			"<leader>z",
			function()
				Snacks.zen()
			end,
			desc = "Snacks: Toggle zen mode",
		},
	},
	config = function(_, opts)
		require("snacks").setup(opts)
		Snacks.toggle.inlay_hints():map("<leader>uh")
	end,
}
