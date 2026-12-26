return {
	"akinsho/bufferline.nvim",
	version = "*",
	dependencies = "nvim-tree/nvim-web-devicons",
	config = function()
		local bufferline = require("bufferline")
		bufferline.setup({
			options = {
				mode = "buffers",
				style_preset = {
					bufferline.style_preset.no_italic,
				},

				diagnostics = "nvim_lsp",

				diagnostics_indicator = function(count, level)
					local icon = level:match("error") and " " or " "
					return " " .. icon .. count
				end,
			},
			-- highlights = require("rose-pine.plugins.bufferline"),
			highlights = {
				close_button = { fg = "#ff0000" },
				close_button_visible = { fg = "#ff0000" },
				close_button_selected = { fg = "#ff0000" },
			},
		})
		vim.keymap.set("n", "<Tab>", "<Cmd>BufferLineCycleNext<CR>")
		vim.keymap.set("n", "<S-Tab>", "<Cmd>BufferLineCyclePrev<CR>")

		vim.keymap.set("n", "<leader>bp", "<Cmd>BufferLinePick<CR>")
		vim.keymap.set("n", "<leader>bc", "<Cmd>bdelete<CR>")
	end,
}
