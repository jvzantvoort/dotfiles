-- Only options that differ from Neovim's defaults live here (see :h vim_diff).
local opt = vim.opt

-- Files and search
opt.path:append("**")
opt.wildignore = { "*.pyc", "*.pyo", "*.so", "*.swp", "*.zip" }
opt.isfname:append("@-@")
opt.hlsearch = false
opt.swapfile = false
opt.undofile = true -- undodir defaults to stdpath("state") .. "/undo"

-- Windows
opt.splitbelow = true
opt.splitright = true
opt.winminheight = 0
opt.winminwidth = 0

-- Editing and display
opt.whichwrap = "[,]"
opt.number = true
opt.visualbell = true
opt.termguicolors = true
opt.scrolloff = 8
opt.signcolumn = "yes"
opt.updatetime = 50
opt.colorcolumn = "80"
opt.list = true
opt.listchars = { tab = "»»", trail = "·", nbsp = "~" }

opt.statusline = table.concat({
  "%f ",
  "%h%m%r%w",
  "[%{strlen(&ft)?&ft:'none'}, ",
  "%{strlen(&fenc)?&fenc:&enc}, ",
  "%{&fileformat}]",
  "%=",
  "%b,0x%-8B ",
  "%c,%l/ ",
  "%L %P",
})

-- Python provider (for UltiSnips): a dedicated venv, so an activated project
-- venv without pynvim doesn't break it. Recreate with:
--   python3 -m venv ~/.local/share/nvim/python-venv
--   ~/.local/share/nvim/python-venv/bin/pip install pynvim
vim.g.python3_host_prog = vim.fn.stdpath("data") .. "/python-venv/bin/python"

-- netrw
vim.g.netrw_banner = 0
vim.g.netrw_browse_split = 4
vim.g.netrw_altv = 1
vim.g.netrw_liststyle = 3
