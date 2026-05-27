return {
	{ "williamboman/mason.nvim" },
	{ "williamboman/mason-lspconfig.nvim" },
	{ "hrsh7th/cmp-nvim-lsp" },
	{ "L3MON4D3/LuaSnip" },

	{
		"neovim/nvim-lspconfig",
		config = function()
			require("mason").setup({})
			require("mason-lspconfig").setup({
				ensure_installed = { "ts_ls", "rust_analyzer" },
			})

			-- apply cmp completion capabilities to every server
			vim.lsp.config("*", {
				capabilities = require("cmp_nvim_lsp").default_capabilities(),
			})

			vim.lsp.config("ts_ls", {
				settings = {
					typescript = {
						preferences = {
							importModuleSpecifierPreference = "relative",
						},
					},
					javascript = {
						preferences = {
							importModuleSpecifierPreference = "relative",
						},
					},
				},
			})

			-- custom keymaps (Neovim 0.11+ provides grn/gra/grr/gri/K/<C-s> by default)
			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(event)
					local opts = { buffer = event.buf, remap = false }

					-- i use these often
					vim.keymap.set("n", "gd", function()
						vim.lsp.buf.definition()
					end, opts)

					vim.keymap.set("n", "K", function()
						vim.lsp.buf.hover()
					end, opts)

					vim.keymap.set("n", "<leader>e", function()
						vim.diagnostic.open_float()
					end, opts)

					vim.keymap.set("n", "<leader>ca", function()
						vim.lsp.buf.code_action()
					end, opts)

					vim.keymap.set("i", "<C-h>", function()
						vim.lsp.buf.signature_help()
					end, opts)

					-- i don't use these much
					vim.keymap.set("n", "<leader>vws", function()
						vim.lsp.buf.workspace_symbol()
					end, opts)

					vim.keymap.set("n", "<leader>vrr", function()
						vim.lsp.buf.references()
					end, opts)

					vim.keymap.set("n", "<leader>vrn", function()
						vim.lsp.buf.rename()
					end, opts)
				end,
			})
		end,
	},

	{
		"hrsh7th/nvim-cmp",
		config = function()
			local cmp = require("cmp")
			local luasnip = require("luasnip")

			cmp.setup({
				snippet = {
					expand = function(args)
						luasnip.lsp_expand(args.body)
					end,
				},
				sources = {
					{ name = "nvim_lsp" },
					{ name = "luasnip" },
				},
				mapping = cmp.mapping.preset.insert({
					["<CR>"] = cmp.mapping.confirm({ select = false }),
					["<C-Space>"] = cmp.mapping.complete(),
				}),
			})
		end,
	},
}
