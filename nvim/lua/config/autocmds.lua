-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

local autosave = vim.api.nvim_create_augroup("user_autosave", { clear = true })

vim.api.nvim_create_autocmd({ "FocusLost", "BufLeave", "InsertLeave", "TextChanged" }, {
  group = autosave,
  callback = function(event)
    local buftype = vim.bo[event.buf].buftype
    if buftype ~= "" then
      return
    end

    local name = vim.api.nvim_buf_get_name(event.buf)
    if name == "" or not vim.bo[event.buf].modified or not vim.bo[event.buf].modifiable then
      return
    end

    vim.api.nvim_buf_call(event.buf, function()
      vim.cmd("silent! write")
    end)
  end,
})
