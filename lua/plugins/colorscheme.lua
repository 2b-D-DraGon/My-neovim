return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "gruvbox",
      -- colorscheme = function()
      --   require("catppuccin").load()
      -- end,
    },
  },
  -- Gruvbox主题配置
  {
    "git@github.com:ellisonleao/gruvbox.nvim.git",
    lazy = false,  -- 不懒加载，确保能被正确应用
    priority = 1000,  -- 最高优先级
    config = function()
      require("gruvbox").setup({
        undercurl = true,
        underline = true,
        bold = true,
        italic = {
          strings = true,
          comments = true,
          folds = true,
        },
        strikethrough = true,
        contrast = "soft",  -- 柔和的对比度
        dim_inactive = false,
        transparent_mode = true,
        -- 自定义高亮
        overrides = {
          Comment = { fg = "#928374", italic = true },
          Function = { fg = "#fabd2f", bold = true },
        },
      })
    end,
  },

  {
    "catppuccin/nvim",
    lazy = true,
    name = "catppuccin",
    opts = {
      color_overrides = {
        mocha = {
          base = "#060b16",
          mantle = "#090f1d",
          crust = "#0b1625",
        },
      },
      integrations = {
        aerial = true,
        alpha = true,
        cmp = true,
        dashboard = true,
        flash = true,
        grug_far = true,
        gitsigns = true,
        headlines = true,
        illuminate = true,
        indent_blankline = { enabled = true },
        leap = true,
        lsp_trouble = true,
        mason = true,
        markdown = true,
        mini = true,
        native_lsp = {
          enabled = true,
          underlines = {
            errors = { "undercurl" },
            hints = { "undercurl" },
            warnings = { "undercurl" },
            information = { "undercurl" },
          },
        },
        navic = { enabled = true, custom_bg = "lualine" },
        neotest = true,
        neotree = true,
        noice = true,
        notify = true,
        semantic_tokens = true,
        telescope = true,
        treesitter = true,
        treesitter_context = true,
        which_key = true,
      },
    },
  },
}
