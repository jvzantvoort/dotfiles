-- Filetype detection for extensions Neovim does not know (replaces ftdetect/).
vim.filetype.add({
  extension = {
    asd = "asciidoc", -- note: overrides Neovim's default (lisp/ASDF)
    article = "docbk",
    book = "docbk",
    dbk = "docbk",
    gtmpl = "gtmpl",
    irst = "rst",
    plantuml = "plantuml",
    pu = "plantuml",
    puml = "plantuml",
    tuml = "plantuml",
    uml = "plantuml",
  },
  pattern = {
    -- Fallback: any otherwise undetected file starting with @startuml.
    [".*"] = {
      function(_, bufnr)
        local first = vim.api.nvim_buf_get_lines(bufnr, 0, 1, false)[1] or ""
        if first:find("@startuml", 1, true) then
          return "plantuml"
        end
      end,
      { priority = -math.huge },
    },
  },
})
