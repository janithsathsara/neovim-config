vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<leader>Q", "<Cmd>q<CR>", { desc = "Exit" })
vim.keymap.set("n", "<leader>w", "<Cmd>w<CR>", { desc = "Save" })

vim.keymap.set("n", "<leader>m", "GVgg")
vim.keymap.set("v", "J", ":m '>+1<CR><CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR><CR>gv=gv")
vim.keymap.set("n", "<leader>y", '"+y')
vim.keymap.set("v", "<leader>y", '"+y')
vim.keymap.set("n", "<leader>Y", '"+Y')
vim.keymap.set("i", "<C-l>", function()
	return "<Delete>"
end, { noremap = true, silent = true, expr = true, desc = "delete rightside in insert mode" })
vim.keymap.set("x", "p", [["_dP]], { desc = "Paste over selection without losing yanked text" })
vim.keymap.set({ "n", "v" }, "<M-d>", [["_d]], { desc = "Delete without yanking" })

vim.keymap.set("n", "<leader>pl", "<Cmd>Lazy<CR>")
vim.keymap.set("n", "<leader>pm", "<Cmd>Mason<CR>")

-- vim.keymap.set("n", "<C-V>", [["+p]], { desc = "copy from os clipboard" })
vim.keymap.set("n", "G", "Gzz", { desc = "Move to the bottom of the page" })
vim.keymap.set("n", "<C-d>", "<C-d>zz_", { desc = "move the cursor down half page" })
vim.keymap.set("n", "<C-u>", "<C-u>zz_", { desc = "move the cursor up half page" })
vim.keymap.set("n", "<C-f>", "<C-f>zz_", { desc = "move the cursor up half page" })
vim.keymap.set("n", "<C-b>", "<C-b>zz_", { desc = "move the cursor up half page" })
vim.keymap.set("n", "}", "}zz_", { desc = "move the cursor up half page" })
vim.keymap.set("n", "{", "{zz_", { desc = "move the cursor up half page" })
vim.keymap.set("n", "n", "nzzzv", { desc = "something" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "something else" })
vim.keymap.set("n", "<leader>lg", vim.lsp.buf.format, { desc = "LSP format" })
vim.keymap.set("v", ">", ">gv", { desc = "Intend right" })
vim.keymap.set("v", "<", "<gv", { desc = "Indent left" })

vim.keymap.set("n", "<M-d>", "<cmd>Multi<cr>", { desc = "Place a cursor in next occurrence" })
vim.keymap.set("n", "<M-s>", "<cmd>MultiR<cr>", { desc = "Place a cursor in next occurrence" })

--close all buffers remap
vim.keymap.set("n", "<leader>C", "<Cmd>bufdo bdelete<CR><Cmd>Alpha<CR>", { desc = "close all buffers" })

--Close current Buffer remap and go to header file
vim.keymap.set("n", "<leader>c", "<Cmd>bdelete<CR>", { desc = "close current buffer" })

-- Quickfix list

vim.keymap.set("n", "<leader>sq", "<Cmd>copen<CR>", { desc = "Open quickfix list" })
vim.keymap.set("n", "<leader>sn", "<Cmd>cnext<CR>", { desc = "Next quickfix item" })
vim.keymap.set("n", "<leader>sp", "<Cmd>cprevious<CR>", { desc = "Previous quickfix item" })
vim.keymap.set("n", "<leader>sz", "<Cmd>cwindow<CR>", { desc = "Open quickfix list in window" })

--Undo tree
vim.keymap.set("n", "<leader>t", "<cmd>Undotree<cr>", { desc = "Undo tree" })

--unmap keys
-- vim.keymap.set('n', 'x', '<Nop>', { silent = true })
-- vim.keymap.set('v', 'x', '<Nop>', { silent = true })
-- vim.keymap.set("v", "s", "<Nop>", { silent = true }) --Fix: mini-ai not working correctly
-- vim.keymap.set("n", "s", "<Nop>", { silent = true }) --Fix: mini-ai not working correctly

-- vim.keymap.set("s", "s", "s", { silent = true }) --Fix: s not working in select mode
-- vim.keymap.set("s", "S", "S", { silent = true }) --Fix: s not working in select mode
-- vim.keymap.set("s", "K", "K", { silent = true }) --Fix: Map back the KJ motions to normal in select mode
-- vim.keymap.set("s", "J", "J", { silent = true }) --Fix: Map back the KJ motions to normal in select mode

vim.api.nvim_create_user_command("Cl", function()
	vim.cmd("normal! zz")
end, { desc = "Center the current line" })

vim.api.nvim_create_user_command("Ct", function()
	vim.cmd("normal! zt")
end, { desc = "Current line to the top" })

vim.api.nvim_create_user_command("Cb", function()
	vim.cmd("normal! zb")
end, { desc = "Current line to the bottom" })
