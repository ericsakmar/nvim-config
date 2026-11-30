-- biome in projects with a biome.json, prettier everywhere else
local biome_or_prettier = { "biome-check", "prettier", stop_after_first = true }

return {
	"stevearc/conform.nvim",

	config = function()
		require("conform").setup({
			formatters_by_ft = {
				lua = { "stylua" },
				javascript = biome_or_prettier,
				javascriptreact = biome_or_prettier,
				typescript = biome_or_prettier,
				typescriptreact = biome_or_prettier,
				html = biome_or_prettier,
				css = biome_or_prettier,
				json = biome_or_prettier,
				markdown = { "prettier" },
				yaml = { "prettier" },
				elm = { "elm_format" },
			},
			formatters = {
				["biome-check"] = {
					-- only run when a biome.json is found
					require_cwd = true,
				},
			},
			format_on_save = {
				timeout_ms = 2000,
				lsp_format = "fallback",
			},
		})
	end,
}
