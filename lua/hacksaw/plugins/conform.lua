-- biome in projects with a biome.json, prettier everywhere else
local biome_or_prettier = { "biome-check", "prettier", stop_after_first = true }

-- biome's safe fixes run on save; this also applies the unsafe ones
local function biome_fix()
	require("conform").format({ formatters = { "biome-unsafe" }, async = true })
end

return {
	"stevearc/conform.nvim",
	event = "BufWritePre",
	cmd = "ConformInfo",
	keys = {
		{ "<leader>fa", biome_fix, desc = "Biome fix (incl. unsafe)" },
	},
	init = function()
		vim.api.nvim_create_user_command("BiomeFix", biome_fix, { desc = "Biome fix (incl. unsafe)" })
	end,
	opts = {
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
			-- only run biome when a biome.json is found
			["biome-check"] = { require_cwd = true },
			["biome-unsafe"] = {
				inherit = "biome-check",
				args = { "check", "--write", "--unsafe", "--stdin-file-path", "$FILENAME" },
				require_cwd = true,
			},
		},
		format_on_save = {
			timeout_ms = 2000,
			lsp_format = "fallback",
		},
	},
}
