return {
	{
		"datsfilipe/min-theme.nvim",
		name = "min-theme",
		config = function()
			-- vim.cmd.colorscheme("min-theme")
		end,
	},
	{
		"catppuccin/nvim",
		name = "catppuccin",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("catppuccin")
		end,
	},
}
