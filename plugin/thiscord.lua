if vim.g.loaded_thiscord then
	return
end
vim.g.loaded_thiscord = true

vim.api.nvim_create_user_command("Thiscord", function(o)
	require("thiscord").command(o.fargs[1])
end, {
	nargs = 1,
	complete = function()
		return { "hello" }
	end,
})
