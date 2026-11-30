-- Copilot through Neovim's built-in inline completion (0.12+).
-- The `copilot` server (copilot-language-server) is installed by Mason and
-- enabled by mason-lspconfig; sign in once with :LspCopilotSignIn.
local M = {}

-- same as copilot.vim's defaults: no suggestions while writing commit messages
local disabled_filetypes = { "gitcommit", "gitrebase" }

function M.setup()
	vim.lsp.inline_completion.enable()

	vim.api.nvim_create_autocmd("FileType", {
		group = vim.api.nvim_create_augroup("hacksaw_copilot", { clear = true }),
		pattern = disabled_filetypes,
		callback = function(args)
			vim.lsp.inline_completion.enable(false, { bufnr = args.buf })
		end,
	})

	-- <Tab>: accept the suggestion, else jump to the next snippet stop, else a normal tab
	vim.keymap.set("i", "<Tab>", function()
		if vim.lsp.inline_completion.get() then
			return ""
		end
		if vim.snippet.active({ direction = 1 }) then
			return "<Cmd>lua vim.snippet.jump(1)<CR>"
		end
		return "<Tab>"
	end, { expr = true, desc = "Accept Copilot suggestion / next snippet stop" })

	vim.keymap.set("i", "<C-]>", function()
		vim.lsp.inline_completion.select({ count = 1 })
	end, { desc = "Next Copilot suggestion" })

	vim.keymap.set("n", "<leader>ct", function()
		local enabled = not vim.lsp.inline_completion.is_enabled()
		vim.lsp.inline_completion.enable(enabled)
		vim.notify("Copilot suggestions " .. (enabled and "on" or "off"))
	end, { desc = "Toggle Copilot suggestions" })
end

return M
