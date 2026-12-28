local M = {}

function M.setup(opts)
	require("thiscord.config").setup(opts)
end

function M.command(sub)
	if sub == "hello" then
		local file = vim.fn.expand("%:t")
		vim.notify("thiscord: sedang membuka " .. (file ~= "" and file or "(buffer kosong)"))
	else
		vim.notify("thiscord: subcommand tidak dikenal: " .. tostring(sub), vim.log.levels.WARN)
	end
end

return M
