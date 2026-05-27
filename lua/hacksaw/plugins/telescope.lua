return {
	"nvim-telescope/telescope.nvim",

	config = function()
		require("telescope").setup({
			defaults = {
				layout_strategy = "vertical",
			},
		})

		local builtin = require("telescope.builtin")
		local ignore_test_pattern = { "%.test%." }

		local function live_grep_no_tests()
			builtin.live_grep({
				additional_args = function()
					return { "--glob", "!*.test.*" }
				end,
				file_ignore_patterns = ignore_test_pattern,
			})
		end

		local function live_grep_with_tests()
			builtin.live_grep()
		end

		local function refs_no_tests()
			builtin.lsp_references({
				file_ignore_patterns = ignore_test_pattern,
			})
		end

		local function refs_with_tests()
			builtin.lsp_references()
		end

		vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
		vim.keymap.set("n", "<leader>fr", refs_no_tests, {})
		vim.keymap.set("n", "<leader>fR", refs_with_tests, {})
		vim.keymap.set("n", "<leader>fg", live_grep_no_tests, {})
		vim.keymap.set("n", "<leader>fG", live_grep_with_tests, {})
		vim.keymap.set("n", "<C-p>", builtin.find_files, {})
	end,
}
