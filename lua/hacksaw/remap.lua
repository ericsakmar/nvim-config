vim.g.mapleader = " "

local map = vim.keymap.set

-- saving
map("n", "<C-s>", "<cmd>w<cr>", { desc = "Save" })
map("i", "<C-s>", "<esc><cmd>w<cr>", { desc = "Save and leave insert mode" })

-- tabs
map("n", "<TAB>", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<S-TAB>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })

-- tree
map("n", "<leader>t", function()
	Snacks.explorer()
end, { desc = "File explorer" })

-- splits
map("n", "<C-J>", "<C-W><C-J>", { desc = "Window below" })
map("n", "<C-K>", "<C-W><C-K>", { desc = "Window above" })
map("n", "<C-L>", "<C-W><C-L>", { desc = "Window right" })
map("n", "<C-H>", "<C-W><C-H>", { desc = "Window left" })

-- other helpful things
map("n", "<leader>h", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })
map("n", "<leader>light", "<cmd>set background=light<cr>", { desc = "Light background" })
map("n", "<leader>dark", "<cmd>set background=dark<cr>", { desc = "Dark background" })

-- stuff I copied from the Primagen
-- (these use ":" on purpose: the visual range / an open command line is the point)
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
map("n", "<C-d>", "<C-d>zz", { desc = "Half page down, centered" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up, centered" })
map("n", "n", "nzzzv", { desc = "Next match, centered" })
map("n", "N", "Nzzzv", { desc = "Previous match, centered" })
map({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to clipboard" })
map("n", "<leader>Y", [["+Y]], { desc = "Yank line to clipboard" })
map("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Substitute word under cursor" })

-- git
map("n", "<leader>g", function()
	require("vim-fugitive-toggle").toggle()
end, { desc = "Toggle fugitive" })

-- quickfix
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("hacksaw_quickfix", { clear = true }),
	pattern = "qf",
	callback = function()
		map("n", "dd", function()
			local items = vim.fn.getqflist()
			local idx = vim.fn.line(".")
			table.remove(items, idx)
			vim.fn.setqflist(items, "r")
			vim.fn.cursor(math.min(idx, #items), 1)
		end, { buffer = true, desc = "Remove item from quickfix list" })
	end,
})
