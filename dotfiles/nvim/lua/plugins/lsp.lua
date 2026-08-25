return {
	{
		"mason-org/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"mason-org/mason-lspconfig.nvim",
		opts = {
			ensure_installed = { "lua_ls", "ts_ls" },
		},
	},
	{
		"neovim/nvim-lspconfig",
		config = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			local lspconfig = vim.lsp.config
			local telescope = require("telescope.builtin")
			local keymap = vim.keymap.set

			lspconfig("*", { capabilities = capabilities })

			keymap("n", "K", vim.lsp.buf.hover, {})
			keymap("n", "gd", vim.lsp.buf.definition, {})
			keymap("n", "gr", telescope.lsp_references, {})
			keymap("n", "gi", telescope.lsp_implementations, {})
			keymap("n", "<leader>ca", vim.lsp.buf.code_action, {})
		end,
	},
}
