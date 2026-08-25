return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		lazy = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		config = function()
			require("neo-tree").setup({
				close_if_last_window = true,
				filesystem = {
					filtered_items = {
						visible = true,
						hide_gitignored = false,
						hide_dotfiles = false,
						hide_by_name = { ".git" },
						never_show = { ".git" },
					},
				},
				window = {
					width = 30,
				},
			})
			local opts = { silent = true }
			vim.keymap.set("n", "<leader>pv", ":Neotree toggle filesystem reveal left<CR>", opts)
		end,
	},
}
