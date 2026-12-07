return {
  "stevearc/oil.nvim",
  lazy = false,
  dependencies = { "echasnovski/mini.icons" },
  keys = {
    { "-", "<cmd>Oil<cr>", desc = "Oil: Open Parent Directory" },
    { "<leader>of", "<cmd>Oil --float<cr>", desc = "Oil: Open Floating Window" },
  },
  opts = {
    keymaps = {
      ["<C-h>"] = false,
      ["<C-l>"] = false,
      ["<leader>or"] = "actions.refresh",
    },
    view_options = { show_hidden = true },
  },
}
