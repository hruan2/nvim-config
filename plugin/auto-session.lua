vim.pack.add({
	{
		src = "https://github.com/rmagatti/auto-session",
		name = "auto-session",
	},
}, { load = true })

local auto_session = require("auto-session")

auto_session.setup({
	---enables autocomplete for opts
	---@module "auto-session"
	---@type AutoSession.Config
	suppressed_dirs = { "~/", "~/Projects", "~/Downloads", "/" },
	log_level = "error",
	git_use_branch_name = true,
	enabled = true,
	pre_save_cmds = {
		-- Wipe directory buffers (netrw from :Ex or `nvim .`). :mksession writes
		-- a buffer for the cwd as `badd +1 ` with no name, and that line fails
		-- with E471 when the session loads.
		function()
			for _, buf in ipairs(vim.api.nvim_list_bufs()) do
				local name = vim.api.nvim_buf_get_name(buf)
				if name ~= "" and vim.fn.isdirectory(name) == 1 then
					pcall(vim.api.nvim_buf_delete, buf, { force = true })
				end
			end
		end,
	},
})

vim.api.nvim_create_user_command("Restart", function()
	auto_session.SaveSession()
	vim.cmd("restart")
end, {})
