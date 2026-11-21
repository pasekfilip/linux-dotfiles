-- mapleader is set in init.lua: it has to be in place before lazy.setup().
local set = vim.keymap.set
local api = vim.api

set("n", "<C-s>", ":w<CR>", { desc = "Save file", noremap = true, silent = true })
set("i", "<C-s>", "<cmd>:w<CR>", { desc = "Save file", noremap = true, silent = true })

-- window management. <C-w> is left to vim: <C-w>o only this window (Emacs
-- C-x 1), <C-w>c close this one (C-x 0), <C-w>w next window (C-x o).
set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" })
set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" })
set("n", "<C-h>", "<C-w>h")
set("n", "<C-j>", "<C-w>j")
set("n", "<C-k>", "<C-w>k")
set("n", "<C-l>", "<C-w>l")

local function resize(direction, vertical)
	vertical = vertical or ""
	local current_window_num = vim.fn.winnr()
	local count_left = vim.fn.winnr(direction)

	if count_left == current_window_num then
		vim.cmd(vertical .. " resize -2")
	else
		vim.cmd(vertical .. " resize +2")
	end
end

set("n", "<C-left>", function()
	resize("1h", "vertical")
end)

set("n", "<C-right>", function()
	resize("1l", "vertical")
end)

set("n", "<C-up>", function()
	resize("1k")
end)

set("n", "<C-down>", function()
	resize("1j")
end)

set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search with esc" })
set("t", "<Esc>", "<C-\\><C-n>", { desc = "Go into the normal mode in terminal mode" })

set("v", "J", ":m '>+1<CR>gv=gv")
set("v", "K", ":m '<-2<CR>gv=gv")

set("n", "<C-d>", "<C-d>zz")
set("n", "<C-u>", "<C-u>zz")

set("n", "n", "nzzzv")
set("n", "N", "Nzzzv")

set("x", ">", ">gv")
set("x", "<", "<gv")

set("x", "<leader>p", '"_dP', { desc = "When pasting over selected it sends it to the void register" })

set("n", "<leader>i", function()
	require("task").toggle()
end)

-- Async compile into the quickfix window, see lua/compile.lua
set("n", "<leader>m", function()
	require("compile").recompile()
end, { desc = "Recompile (or compile)" })
set("n", "<leader>M", function()
	require("compile").compile()
end, { desc = "Compile (prompt for command)" })
set("n", "<C-c>", function()
	return require("compile").kill() and "" or "<C-c>"
end, { expr = true, desc = "Kill compile job (or plain <C-c>)" })

-- Copy Full File-Path
set("n", "<leader>yp", function()
	local path = vim.fn.expand("%:p")
	vim.fn.setreg("+", path)
	print("file:", path)
end)

-- if there is wrap it takes into account the wrap
-- so it dosent skip the whole line but i dont have wrap on lol
set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true })
set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true })

-- multicursor
set("n", "<c-q>", function()
    local mc_ns = vim.api.nvim_create_namespace('nvim.multicursor')
    vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
    end , { desc = "clear mutlicursor"})

set("n", "<leader>u", function()
	for _, win in ipairs(api.nvim_tabpage_list_wins(0)) do
		if vim.bo[api.nvim_win_get_buf(win)].filetype == "nvim-undotree" then
			api.nvim_win_close(win, true)
			return
		end
	end
	vim.cmd.packadd("nvim.undotree")
	require("undotree").open()
end, { desc = "Toggle undo tree" })

-- Rename under cursor
set("n", "<leader>r", function()
    local word = vim.fn.expand("<cword>")
    local rename
    local opts = { prompt = 'Enter new name: ', scope = 'buffer' }
    vim.ui.input(opts, function(input)
        rename = input
    end)

    vim.cmd("silent grep! -w " .. word)
    vim.cmd("copen")
    vim.cmd("%s/".. word .. "/" .. rename .. "/gc")

end
, { desc = "In house lsp rename"})

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'help',
  callback = function(ev)
    vim.keymap.set('n', '<CR>', '<C-]>', { buffer = ev.buf })
    vim.keymap.set('n', '<BS>', '<C-T>', { buffer = ev.buf })
  end,
})

