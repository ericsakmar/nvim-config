return {
	"stevearc/conform.nvim",

	config = function()
		require("conform").setup({
			formatters_by_ft = {
				lua = { "stylua" },
				javascript = { "biome-check" },
				javascriptreact = { "biome-check" },
				typescript = { "biome-check" },
				typescriptreact = { "biome-check" },
				html = { "biome-check" },
				css = { "biome-check" },
				markdown = { "prettier" },
				yml = { "prettier" },
				json = { "biome-check" },
			},
			format_on_save = {
				timeout_ms = 2000,
				lsp_format = "fallback",
			},
		})
	end,
}
