local map = function(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { silent = true, desc = desc })
end

map("<C-J>", "<C-W>j<C-W>_", "Go to window below and maximize")
map("<C-K>", "<C-W>k<C-W>_", "Go to window above and maximize")
map("<F6>", "<cmd>setlocal spell! spelllang=en_us<cr>", "Toggle spell check")
map("<S-Left>", "<cmd>vertical resize +5<cr>", "Widen window")
map("<S-Right>", "<cmd>vertical resize -5<cr>", "Narrow window")
map("<S-Up>", "<cmd>resize +5<cr>", "Heighten window")
map("<S-Down>", "<cmd>resize -5<cr>", "Shorten window")
