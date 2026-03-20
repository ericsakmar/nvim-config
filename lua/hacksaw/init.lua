require("hacksaw.remap")
require("hacksaw.set")

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("hacksaw.plugins")

vim.api.nvim_create_user_command("BiomeFix", function()
	vim.cmd("write")
	vim.fn.system("npx biome check --apply-unsafe " .. vim.fn.shellescape(vim.fn.expand("%:p")))
	vim.cmd("edit")
end, {})

