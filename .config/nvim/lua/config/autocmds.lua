local group = vim.api.nvim_create_augroup("CustomAutocmds", { clear = true })

-- Reset manually enabled paste mode when leaving insert mode
vim.api.nvim_create_autocmd("InsertLeave", {
	group = group,
	command = "set nopaste",
})

-- Disable the concealing in some file formats
-- The default conceallevel is 3 in LazyVim
-- vim.api.nvim_create_autocmd("FileType", {
--   pattern = { "markdown" },
--   callback = function()
--     vim.opt.conceallevel = 0
--   end,
-- })

-- 2-space indentation for web, config, and scripting languages
vim.api.nvim_create_autocmd("FileType", {
	pattern = {
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",
		"json",
		"jsonc",
		"css",
		"scss",
		"html",
		"yaml",
		"markdown",
		"toml",
		"xml",
		"graphql",
		"astro",
		"svelte",
		"vue",
		"elixir",
		"ruby",
		"sh",
		"bash",
		"zsh",
		"terraform",
	},
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.softtabstop = 2
	end,
})

-- Hard tabs for Makefile and GDScript
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "make", "gdscript" },
	callback = function()
		vim.opt_local.expandtab = false
	end,
})

-- Show all whitespaces in Makefile (mirrors Zed's show_whitespaces: "all")
vim.api.nvim_create_autocmd("FileType", {
	pattern = "make",
	callback = function()
		vim.opt_local.list = true
		vim.opt_local.listchars = { tab = "→ ", space = "·", trail = "·" }
	end,
})
