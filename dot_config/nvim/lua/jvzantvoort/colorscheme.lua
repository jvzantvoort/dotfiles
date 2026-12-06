-- Read-only buffers get a distinct colorscheme as a visual warning.
local function update_colors()
  local name = vim.bo.readonly and "pablo" or "catppuccin-mocha"
  if vim.g.colors_name == name then
    return
  end
  if not pcall(vim.cmd.colorscheme, name) then
    vim.cmd.colorscheme("default")
  end
end

update_colors()
vim.api.nvim_create_autocmd("BufReadPost", {
  group = vim.api.nvim_create_augroup("jvzantvoort-colors", { clear = true }),
  callback = update_colors,
})
