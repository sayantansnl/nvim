return {
	"ghifarit53/tokyonight-vim",
	priority = 1000,
	lazy = false,
	config = function()
		vim.g.tokyonight_style = "night"
		vim.cmd([[colorscheme tokyonight]])
	end,
}
