return {
  {
    "HakonHarnes/img-clip.nvim",
    ft = { "markdown" },
    opts = {
      default = {
        dir_path = "assets",
      },
      filetypes = {
        markdown = {
          template = "![Image]($FILE_PATH)",
        },
      },
    },
    keys = {
      { "<leader>p", "<cmd>PasteImage<cr>", desc = "Paste Image" },
    },
  },
}
