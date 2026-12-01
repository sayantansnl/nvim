return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").setup({})

		require("nvim-treesitter").install({
			"html",
			"tsx",
			"typescript",
			"javascript",
			"go",
			"odin",
			"lua",
			"css",
			"python",
		})

		vim.api.nvim_create_autocmd("FileType", {
			pattern = {
				"html",
				"typescriptreact",
				"typescript",
				"javascriptreact",
				"javascript",
				"go",
				"odin",
				"lua",
				"css",
				"python",
			},
			callback = function()
				pcall(vim.treesitter.start)
			end,
		})
	end,
}
