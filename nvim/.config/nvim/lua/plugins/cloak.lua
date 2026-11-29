return {
  "laytan/cloak.nvim",
  event = "BufReadPre",
  keys = {
    { "<leader>ct", "<cmd>CloakToggle<cr>",      desc = "Toggle cloak" },
    { "<leader>cp", "<cmd>CloakPreviewLine<cr>", desc = "Cloak preview line" },
  },
  opts = {
    enabled = true,
    cloak_character = "*",
    highlight_group = "Comment",
    patterns = {
      {
        file_pattern = { ".env*", "wrangler.toml", ".dev.vars" },
        cloak_pattern = "=.+",
      },
      {
        file_pattern = { "secrets.json" },
        cloak_pattern = ':%s*".+"',
      },
    },
  },
}
