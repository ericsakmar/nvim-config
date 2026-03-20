return {
	"nvim-lua/plenary.nvim",
	"tpope/vim-fugitive",
	"tpope/vim-repeat",
	"tpope/vim-surround",
	"christoomey/vim-sort-motion", -- TODO replace this with something new?
	"wcascades/vim-fugitive-toggle",
	"github/copilot.vim",

	{
		"numToStr/Comment.nvim",
		opts = {
			-- add any options here
		},
		lazy = false,
	},

	{
		"OXY2DEV/markview.nvim",
		lazy = false,

		-- Completion for `blink.cmp`
		-- dependencies = { "saghen/blink.cmp" },
	},

	-- TODO consider
	-- Plug 'folke/trouble.nvim'
}
