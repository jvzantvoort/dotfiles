vim.opt_local.expandtab = true
vim.opt_local.shiftwidth = 4
vim.opt_local.softtabstop = 4
vim.opt_local.tabstop = 4
vim.opt_local.makeprg = "perl -c %"
vim.keymap.set("n", "<C-N>", "<cmd>!perl -c %<cr>", { buffer = true, desc = "Perl syntax check" })
