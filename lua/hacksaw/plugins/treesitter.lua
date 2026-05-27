return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",

	config = function()
		require("nvim-treesitter").install({
			"c",
			"lua",
			"vim",
			"vimdoc",
			"query",
			"javascript",
			"jsx",
			"typescript",
			"tsx",
			"c_sharp",
		})

		vim.api.nvim_create_autocmd("FileType", {
			pattern = {
				"c",
				"lua",
				"vim",
				"vimdoc",
				"query",
				"javascript",
				"javascriptreact",
				"typescript",
				"typescriptreact",
				"cs",
			},
			callback = function()
				pcall(vim.treesitter.start)
			end,
		})
	end,
}
