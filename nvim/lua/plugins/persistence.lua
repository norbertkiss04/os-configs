return {
  {
    "folke/persistence.nvim",
    opts = {
      options = vim.opt.sessionoptions:get(),
    },
    init = function()
      local function clean_session_buffers()
        local args = vim.fn.argv()
        local keep_args = {}
        local cwd = vim.fn.fnamemodify(vim.fn.getcwd(), ":p")

        local function is_project_file(path)
          local full_path = vim.fn.fnamemodify(path, ":p")
          return vim.fn.isdirectory(full_path) == 0 and vim.startswith(full_path, cwd)
        end

        for _, arg in ipairs(args) do
          if is_project_file(arg) then
            table.insert(keep_args, arg)
          end
        end

        if #keep_args ~= #args then
          vim.cmd("silent! %argdelete")
          for _, arg in ipairs(keep_args) do
            vim.cmd("silent! argadd " .. vim.fn.fnameescape(arg))
          end
        end

        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
          local name = vim.api.nvim_buf_get_name(buf)
          if name ~= "" and vim.bo[buf].buftype == "" and not is_project_file(name) then
            if buf == vim.api.nvim_get_current_buf() then
              vim.cmd.enew()
            end

            pcall(vim.api.nvim_buf_delete, buf, { force = true })
          end
        end
      end

      vim.api.nvim_create_autocmd("User", {
        pattern = "PersistenceSavePre",
        callback = clean_session_buffers,
      })
    end,
  },
}
