-- Lint Jenkinsfiles on save.
if vim.fn.expand("%:t") == "Jenkinsfile" and vim.fn.executable("jenkins_file_linter") == 1 then
  local group = vim.api.nvim_create_augroup("jvzantvoort-jenkinsfile", { clear = false })
  vim.api.nvim_clear_autocmds({ group = group, buffer = 0 })
  vim.api.nvim_create_autocmd("BufWritePost", {
    group = group,
    buffer = 0,
    command = "!jenkins_file_linter %",
  })
end
