return {
	"saghen/blink.cmp",
	lazy = false,
	dependencies = { "rafamadriz/friendly-snippets" },
	version = "1.*",

	opts = {
		keymap = {
			preset = "default",
			["<C-e>"] = { "hide", "fallback" },
			["<CR>"] = false,
			["<Tab>"] = { "snippet_forward", "select_next", "fallback" },
			["<S-Tab>"] = { "snippet_backward", "select_prev", "fallback" },
		},

		appearance = {
			nerd_font_variant = "mono",
		},

		signature = { enabled = true },

		completion = {
			list = { selection = { auto_insert = false } },
			documentation = {
				auto_show = true,
				auto_show_delay_ms = 200,
				window = {
					max_width = 80,
					max_height = 20,
				},
			},
			menu = {
				scrollbar = false,
				draw = {
					columns = {
						{ "kind_icon" },
						{ "label", "label_description", gap = 1 },
						{ "source_name" },
					},
					components = {
						source_name = {
							width = { max = 15 },
							text = function(ctx)
								return "[" .. ctx.source_name:sub(1, 3):upper() .. "]"
							end,
							highlight = "BlinkCmpSource",
						},
					},
				},
			},
		},

		enabled = function()
			return vim.bo.buftype ~= "prompt" and vim.bo.filetype ~= "fzf"
		end,
	},
}
