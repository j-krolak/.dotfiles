return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		-- normal mode only; no popup in visual/select/operator-pending
		triggers = { { "<auto>", mode = "n" } },
		spec = {
			{ "<leader>b", group = "buffer" },
			{ "<leader>c", group = "code" },
			{ "<leader>f", group = "find" },
			{ "<leader>g", group = "git" },
			{ "<leader>m", group = "markview" },
			{ "<leader>s", group = "session" },
			{ "<leader>u", group = "ui" },
			{ "<leader>x", group = "trouble" },
			{ "<leader>y", group = "yank" },
		},
	},
	keys = {
		{ "<leader>?", function() require("which-key").show({ global = false }) end, desc = "Buffer keymaps" },
	},
}
