return {
	"folke/persistence.nvim",
	event = "BufReadPre",
	opts = {
		-- add any custom options here
	},
	keys = {
		{
			"<leader>qs",
			function()
				require("persistence").load()
			end,
			desc = "Load session for current directory",
		},
		{
			"<leader>qS",
			function()
				require("persistence").select()
			end,
			desc = "Select a session to load",
		},
	},
}
