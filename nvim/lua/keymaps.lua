require('mini.surround').setup()
require('mini.pick').setup({
	delay = {
		async = 10,
		busy = 50
	},
	mappings = {
	    move_down = '<Tab>',
		move_up = '<S-Tab>',
		toggle_info = '<C-n>',
		toggle_preview = '<C-p>'
	}
})

-- escape from terminal-mode with Ctrl + /
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>')
-- stop highlight
vim.keymap.set('n', '<ESC>', function()
	local ns = vim.api.nvim_get_namespaces()['nvim.multicursor']
	if ns and #vim.api.nvim_buf_get_extmarks(0, ns, 0, -1, {}) > 0 then
		vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
	end
	vim.cmd.nohlsearch()
end, { desc = 'Clear multicursor and search highlight' })
-- cursor movements on windows
vim.keymap.set('n', '<C-j>', '<C-w>j')
vim.keymap.set('n', '<C-k>', '<C-w>k')
vim.keymap.set('n', '<C-h>', '<C-w>h')
vim.keymap.set('n', '<C-l>', '<C-w>l')
-- controll window layout
vim.keymap.set('n', '<leader>wh', '<cmd>split<CR>')
vim.keymap.set('n', '<leader>wv', '<cmd>vsplit<CR>')
vim.keymap.set('n', '<leader>wq', '<cmd>close<CR>')
vim.keymap.set('n', '<C-n>', '<cmd>vertical resize -5<CR>')
vim.keymap.set('n', '<C-m>', '<cmd>vertical resize +5<CR>')
-- change a buffer
vim.keymap.set('n', 'L', '<cmd>bnext<CR>')
vim.keymap.set('n', 'H', '<cmd>bprevious<CR>')
vim.keymap.set('n', '<leader>bd', '<cmd>bdelete<CR>')
-- open diagnostic
vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float)
vim.keymap.set('n', '<leader>x', function ()
	for _, win in ipairs(vim.fn.getwininfo()) do
		if win.quickfix == 1 and win.loclist == 0 then
			vim.cmd('cclose')
			return
		end
	end
	vim.diagnostic.setqflist()
end)
-- use features of a lsp
-- type ':map gr' to see the keybind
vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(args)
		local opts = { buffer = args.buf }
		vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
		vim.keymap.set({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, opts)
	end,
})

-- open todo-list
vim.keymap.set('n', '<leader>t', function ()
	for _, win in ipairs(vim.fn.getwininfo()) do
		if win.quickfix == 1 and win.loclist == 0 then
			vim.cmd('cclose')
			return
		end
	end
	vim.cmd('TodoQuickFix')
end)
-- toggle file explore
local function get_root()
  local root = vim.fs.root(0, { '.git', 'Cargo.toml', 'package.json', 'Makefile' })
  return root or vim.fn.getcwd()
end
vim.keymap.set('n', '<leader>e', function()
	if vim.bo.filetype=='directory' or vim.fn.isdirectory(vim.api.nvim_buf_get_name(0))==1 then
		vim.cmd.bdelete();
	else
		vim.cmd.edit(vim.fn.getcwd())
	end
end)
vim.keymap.set('n', '<leader> ', function ()
	MiniPick.builtin.files(nil, {source = {cwd=get_root()}})
end)
vim.keymap.set('n', '<leader>/', function ()
	MiniPick.builtin.grep_live(nil, {source = {cwd=get_root()}})
end)
-- open lazygit
vim.keymap.set('n', '<leader>gg', '<cmd>LazyGitCurrentFile<CR>')

