vim.pack.add({
	{
		src = "https://github.com/mason-org/mason.nvim",
		name = "mason",
	},
	{
		src = "https://github.com/mason-org/mason-lspconfig.nvim",
		name = "mason-lspconfig",
	},
	{
		src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
		name = "mason-tool-installer",
	},
})

require("mason").setup()

-- Install the LSP servers from plugin/lsp.lua. plugin/lsp.lua enables each
-- server itself, so automatic_enable is off. This also stops servers that are
-- installed but not in Lsp_servers (for example eslint) from starting.
require("mason-lspconfig").setup({
	ensure_installed = vim.tbl_keys(Lsp_servers or {}),
	automatic_enable = false,
})

-- Formatters and linters (Mason package names, not conform/nvim-lint names).
require("mason-tool-installer").setup({
	ensure_installed = {
		"clang-format",
		"eslint_d",
		"latexindent",
		"prettierd",
	},
	run_on_start = true,
})
