local function augroup(name)
	return vim.api.nvim_create_augroup("core_" .. name, { clear = true })
end

-- Visual confirmation when copying text
vim.api.nvim_create_autocmd("TextYankPost", {
	group = augroup("yank_highlight"),
	callback = function()
		vim.hl.on_yank()
	end,
})

-- Auto-refresh files altered externally (e.g., git checkouts)
vim.api.nvim_create_autocmd({ "BufEnter", "FocusGained", "TermClose", "TermLeave" }, {
	group = augroup("check_time"),
	callback = function(event)
		if event.event ~= "BufEnter" or vim.bo[event.buf].buftype == "" then
			vim.cmd("checktime")
		end
	end,
})

-- Snap cursor back to the last known position
vim.api.nvim_create_autocmd("BufReadPost", {
	group = augroup("last_location"),
	callback = function(event)
		local exclude = { gitcommit = true, gitrebase = true }
		if exclude[vim.bo[event.buf].filetype] then
			return
		end

		local mark = vim.api.nvim_buf_get_mark(event.buf, '"')
		local line_count = vim.api.nvim_buf_line_count(event.buf)
		if mark[1] > 0 and mark[1] <= line_count then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

vim.api.nvim_create_autocmd("LspAttach", {
	group = augroup("lsp_attach"),
	callback = function(event)
		vim.keymap.set("n", "gd", "<cmd>FzfLua lsp_definitions<cr>", { buffer = event.buf, desc = "Fzf: Go to definition" })
		vim.keymap.set(
			"n",
			"gri",
			"<cmd>FzfLua lsp_implementations<cr>",
			{ buffer = event.buf, desc = "Fzf: Go to implementation" }
		)
		vim.keymap.set("n", "grr", "<cmd>FzfLua lsp_references<cr>", { buffer = event.buf, desc = "Fzf: Go to references" })
		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = event.buf, desc = "LSP: Code actions" })

		vim.keymap.set("n", "<leader>d", function()
			vim.diagnostic.open_float({
				max_width = 150,
				max_height = 20,
				source = "if_many",
				focusable = false,
			})
		end, { buffer = event.buf, desc = "LSP: Diagnostic under cursor" })
		vim.keymap.set(
			"n",
			"<leader>D",
			"<cmd>FzfLua diagnostics_document<cr>",
			{ buffer = event.buf, desc = "Fzf: Document diagnostics" }
		)
		vim.keymap.set(
			"n",
			"<leader>WD",
			"<cmd>FzfLua diagnostics_workspace<cr>",
			{ buffer = event.buf, desc = "Fzf: Workspace diagnostics" }
		)

		vim.keymap.set("i", "<C-k>", vim.lsp.buf.signature_help, { buffer = event.buf, desc = "LSP: Signature help" })
		vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, { buffer = event.buf, desc = "LSP: Rename symbol" })
	end,
})
