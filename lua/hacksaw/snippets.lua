-- Custom snippets, offered in every filetype through nvim-cmp and expanded with
-- Neovim's built-in vim.snippet (LSP snippet syntax; <Tab>/<S-Tab> jump between stops).
local snippets = {
	log = "console.log($1);$0",
	mui = "import $1 from '@mui/material/$1';$0",
}

local source = {}

function source:complete(_, callback)
	local items = {}
	for label, body in pairs(snippets) do
		table.insert(items, {
			label = label,
			kind = vim.lsp.protocol.CompletionItemKind.Snippet,
			insertText = body,
			insertTextFormat = vim.lsp.protocol.InsertTextFormat.Snippet,
		})
	end
	callback({ items = items, isIncomplete = false })
end

return {
	register = function()
		require("cmp").register_source("snippets", source)
	end,
}
