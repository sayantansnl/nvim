return {
	"neovim/nvim-lspconfig",
	config = function()
		require("plugins.lsp.gopls")
		require("plugins.lsp.vtsls")
		require("plugins.lsp.tailwindcss")
		require("plugins.lsp.ols")
		require("plugins.lsp.docker")
		require("plugins.lsp.basedpyright")
		require("plugins.lsp.lua_ls")
	end,
}
