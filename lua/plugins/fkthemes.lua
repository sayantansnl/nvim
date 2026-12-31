return {
	"flashcodes-themayankjha/fkthemes.nvim",
	event = "VeryLazy",
	dependencies = {
		"MunifTanjim/nui.nvim",
		"nvim-telescope/telescope.nvim",
		-- Add your themes here
		{
			"rose-pine/neovim",
			priority = 1000,
			name = "rose-pine",
			lazy = false,
			config = function()
				require("rose-pine").setup({
					variant = "main", -- auto, main, moon, or dawn
					dark_variant = "main", -- main, moon, or dawn
					dim_inactive_windows = false,
					extend_background_behind_borders = true,

					enable = {
						terminal = true,
						legacy_highlights = true, -- Improve compatibility for previous versions of Neovim
						migrations = true, -- Handle deprecated options automatically
					},

					styles = {
						bold = true,
						italic = false,
						transparency = false,
					},

					groups = {
						border = "muted",
						link = "iris",
						panel = "surface",

						error = "love",
						hint = "iris",
						info = "foam",
						note = "pine",
						todo = "rose",
						warn = "gold",

						git_add = "foam",
						git_change = "rose",
						git_delete = "love",
						git_dirty = "rose",
						git_ignore = "muted",
						git_merge = "iris",
						git_rename = "pine",
						git_stage = "iris",
						git_text = "rose",
						git_untracked = "subtle",

						h1 = "iris",
						h2 = "foam",
						h3 = "rose",
						h4 = "gold",
						h5 = "pine",
						h6 = "foam",
					},

					palette = {
						-- Override the builtin palette per variant
						-- moon = {
						--     base = '#18191a',
						--     overlay = '#363738',
						-- },
					},

					-- NOTE: Highlight groups are extended (merged) by default. Disable this
					-- per group via `inherit = false`
					highlight_groups = {
						-- Comment = { fg = "foam" },
						-- StatusLine = { fg = "love", bg = "love", blend = 15 },
						-- VertSplit = { fg = "muted", bg = "muted" },
						-- Visual = { fg = "base", bg = "text", inherit = false },
					},

					before_highlight = function(group, highlight, palette)
						-- Disable all undercurls
						-- if highlight.undercurl then
						--     highlight.undercurl = false
						-- end
						--
						-- Change palette colour
						-- if highlight.fg == palette.pine then
						--     highlight.fg = palette.foam
						-- end
					end,
				})
				vim.cmd([[colorscheme rose-pine]])
			end,
		},
		{
			"folke/tokyonight.nvim",
			lazy = false,
			priority = 1000,
			name = "tokyonight",
			opts = {
				styles = {
					comments = { italic = true },
					keywords = { italic = false },
					functions = { italic = false },
				},
				style = "moon",
			},
		},
		{
			"shatur/neovim-ayu",
			name = "ayu",
			lazy = false,
			priority = 1000,
			config = function()
				vim.cmd([[colorscheme ayu-mirage]])
			end,
		},
		{
			"rebelot/kanagawa.nvim",
			name = "kanagawa",
			lazy = false,
			priority = 1000,
			config = function()
				-- Default options:
				require("kanagawa").setup({
					compile = false, -- enable compiling the colorscheme
					undercurl = true, -- enable undercurls
					commentStyle = { italic = true },
					functionStyle = {},
					keywordStyle = { italic = false },
					statementStyle = { bold = true },
					typeStyle = {},
					transparent = false, -- do not set background color
					dimInactive = false, -- dim inactive window `:h hl-NormalNC`
					terminalColors = true, -- define vim.g.terminal_color_{0,17}
					colors = { -- add/modify theme and palette colors
						palette = {},
						theme = { wave = {}, lotus = {}, dragon = {}, all = {} },
					},
					overrides = function(colors) -- add/modify highlights
						return {}
					end,
					theme = "wave",
					background = { -- map the value of 'background' option to a theme
						dark = "wave", -- try "dragon" !
						light = "lotus",
					},
				})
				vim.cmd([[colorscheme kanagawa]])
			end,
		},
		{
			"dgox16/oldworld.nvim",
			lazy = false,
			priority = 1000,
		},
		{
			"olimorris/onedarkpro.nvim",
			name = "onedark",
			lazy = false,
			priority = 1000,
			config = function()
				vim.cmd([[colorscheme onedark]])
			end,
		},
		{ "alexmozaidze/palenight.nvim" },
		{ "EdenEast/nightfox.nvim" },
		{
			"kcayme/bearded-arc.nvim",
			lazy = false,
			priority = 1000,
			opts = {},
		},
		{
			"eldritch-theme/eldritch.nvim",
			lazy = false,
			priority = 1000,
			opts = {},
		},
	},
	config = function()
		require("fkthemes").setup({
			themes = {
				"palenight",
				"bearded-arc",
				"rose-pine-main",
				"rose-pine-moon",
				"nightfox",
				"duskfox",
				"carbonfox",
				"terafox",
				"nordfox",
				"dawnfox",
				"dayfox",
				"tokyonight-moon",
				"tokyonight-night",
				"tokyonight-storm",
				"tokyonight-day",
				"ayu-mirage",
				"ayu-dark",
				"ayu-light",
				"eldritch",
				"kanagawa-wave",
				"kanagawa-dragon",
				"kanagawa-lotus",
				"oldworld",
				"onedark",
				"onedark_vivid",
				"vaporwave",
			},
			default_theme = "rose-pine-main",
			transparent_background = false,
		})
	end,
}
