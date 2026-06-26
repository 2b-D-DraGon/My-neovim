return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-mini/mini.nvim",
      {
        "3rd/image.nvim",
        dependencies = "nvim-lua/plenary.nvim",
        config = function()
          require("image").setup({
            backend = "ueberzug",
            max_width = 100,
            max_height = 20,
          })
        end,
      }
    },
    opts = {
      enabled = true,
      file_types = { "markdown" },
      latex = {
        enabled = true,
        converter = "latex2text"
      },
      images = {
        enabled = true,
        width = "80%",
        height = "auto",
        default_extension = "jpg",
        download_remote = true,
        load_timeout = 5000,
      },
    },
    keys = {
      { "<leader>mR", "<cmd>RenderMarkdown toggle<cr>", desc = "Toggle Markdown Preview" },
    },
  },
}
