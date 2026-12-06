-- Indentation comes from the built-in ftplugin (PEP 8 recommended style).
-- Parse Python tracebacks in the quickfix list.
vim.opt_local.errorformat = [[%C %.%#,%A  File "%f"\, line %l%.%#,%Z%[%^ ]%\@=%m]]
