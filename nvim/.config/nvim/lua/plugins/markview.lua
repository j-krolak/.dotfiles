return {
	"OXY2DEV/markview.nvim",
	lazy = false,
	priority = 49,
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},
	opts = {
		preview = {
			filetypes = { "markdown", "typst" },
			ignore_buftypes = {},
			hybrid_modes = { "i" },
		},
	},
	keys = {
		{ "<leader>mt", "<cmd>Markview toggle<cr>", desc = "Markview: toggle preview" },
		{ "<leader>ms", "<cmd>Markview splitToggle<cr>", desc = "Markview: toggle split preview" },
	},
}
