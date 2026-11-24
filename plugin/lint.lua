vim.pack.add({
	{
		src = "https://github.com/mfussenegger/nvim-lint",
		name = "nvim-lint",
	},
})

local lint = require("lint")
local eslint_root = require("eslint_root")

lint.linters_by_ft = {
	javascript = { "eslint_d" },
	javascriptreact = { "eslint_d" },
	typescript = { "eslint_d" },
	typescriptreact = { "eslint_d" },
}

vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
	group = vim.api.nvim_create_augroup("lint", { clear = true }),
	callback = function(args)
		if not lint.linters_by_ft[vim.bo[args.buf].filetype] then
			return
		end

		-- Run eslint_d only when the project has an ESLint config. Run it from
		-- the project root so ESLint finds its plugins (monorepos too).
		local root = eslint_root.find(args.buf)
		if root then
			lint.try_lint(nil, { cwd = root })
		end
	end,
})
