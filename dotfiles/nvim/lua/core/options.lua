local options = {
	autoindent = true,
	backup = false,
	clipboard = "unnamedplus",
	cmdheight = 1,
	colorcolumn = "100",
	completeopt = { "menuone", "noselect" },
	conceallevel = 0,
	cursorline = true,
	expandtab = true,
	fileencoding = "utf-8",
	guicursor = "",
	hlsearch = false,
	ignorecase = true,
	incsearch = true,
	mouse = "a",
	number = true,
	numberwidth = 4,
	pumheight = 10,
	relativenumber = true,
	scrolloff = 8,
	shiftwidth = 4,
	showmode = false,
	showtabline = 0,
	sidescrolloff = 8,
	signcolumn = "yes",
	smartcase = true,
	smartindent = true,
	softtabstop = 4,
	splitbelow = true,
	splitright = true,
	swapfile = false,
	tabstop = 4,
	termguicolors = true,
	timeoutlen = 500,
	undodir = os.getenv("HOME") .. "/.vim/undodir",
	undofile = true,
	updatetime = 50,
	wrap = false,
	writebackup = false,
}

for k, v in pairs(options) do
	vim.opt[k] = v
end

vim.opt.shortmess:append("c")
vim.opt.isfname:append("@-@")
vim.opt.iskeyword:append("-")

vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
