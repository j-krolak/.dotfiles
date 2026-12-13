return {
  "stevearc/aerial.nvim",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons",
  },
  opts = {
    backends = { "lsp", "treesitter", "markdown", "man" },
    layout = { min_width = 30 },
    attach_mode = "global",
    show_guides = true,
    filter_kind = false,
    resize_to_content = true,
  },
  keys = {
    { "<leader>o", "<cmd>AerialToggle!<cr>", desc = "Toggle Aerial outline" },
  },
}
