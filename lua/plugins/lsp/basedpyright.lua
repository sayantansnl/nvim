vim.lsp.config("basedpyright", {
	basedpyright = {
		analysis = {
			autoSearchPaths = true,
			diagnosticMode = "openFilesOnly",
		},
		disableTaggedHints = true,
	},
})

vim.lsp.enable("basedpyright")
