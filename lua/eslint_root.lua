-- Find the root of an ESLint project. nvim-lint and conform use this so that
-- eslint_d only runs in projects that have an ESLint config file.

local M = {}

M.files = {
	-- flat config (ESLint 9+)
	"eslint.config.js",
	"eslint.config.mjs",
	"eslint.config.cjs",
	"eslint.config.ts",
	"eslint.config.mts",
	"eslint.config.cts",
	-- legacy config
	".eslintrc",
	".eslintrc.js",
	".eslintrc.cjs",
	".eslintrc.json",
	".eslintrc.yml",
	".eslintrc.yaml",
}

---@param source integer|string buffer number or path
---@return string? root directory that holds the ESLint config
function M.find(source)
	return vim.fs.root(source, M.files)
end

return M
