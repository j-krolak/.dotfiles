return {
	"folke/persistence.nvim",
	event = "BufReadPre",
	opts = {},
	keys = {
		{ "<leader>ss", function() require("persistence").load() end, desc = "Restore session (cwd)" },
		{ "<leader>sS", function() require("persistence").select() end, desc = "Select session" },
	},
}
