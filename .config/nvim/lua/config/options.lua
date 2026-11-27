-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.clipboard:append({ "unnamedplus" })

-- *.tf is ambiguous (TinyFugue vs Terraform); empty new files would otherwise get ft=tf
vim.g.filetype_tf = "terraform"
