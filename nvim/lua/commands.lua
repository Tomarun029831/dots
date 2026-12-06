vim.api.nvim_create_user_command('Config', function ()
	vim.cmd.edit(vim.fn.stdpath('config'))
end, {nargs=0, desc="open config dir"})

-- https://neovim.io/doc/user/lua/#vim.system()
-- https://neovim.io/doc/user/starting/#-Es
-- ... Use -c or "+" to send commands.
-- https://neovim.io/doc/user/starting/#--headless
vim.api.nvim_create_user_command('UpdatePlugins', function()
	-- https://neovim.io/doc/user/vimfn/#exists()
	-- returns: 2 full match with a command
	if vim.fn.exists(':TSUpdate') > 0 then vim.cmd('TSUpdate') end

	vim.system({ 'nvim', '--headless', '+lua vim.pack.update()', '+write', '+qall!', },
		{ text=true }, function(obj)
			vim.schedule(function()
				vim.notify(obj.stdout..obj.stderr, vim.log.levels.INFO)
			end)
		end)
end, { nargs = 0, desc = 'Update plugins and Tree-sitter parsers headlessly', })

vim.api.nvim_create_user_command('RefreshPlugins', function()
	if vim.pack.get then
		local orphans = {}
		for _, pack in ipairs(vim.pack.get()) do
			if pack.active then goto continue end
			table.insert(orphans, pack.spec.name)
			::continue::
		end
		if #orphans == 0 then return end
		vim.pack.del(orphans)
	end
end, {nargs=0})
