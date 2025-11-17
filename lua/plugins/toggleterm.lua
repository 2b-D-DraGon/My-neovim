return {
  "akinsho/toggleterm.nvim",
  config = function()
    require("toggleterm").setup({
      direction = "float", -- 强制默认方向为浮动窗口
      open_mapping = [[<c-\>]],
      float_opts = {
        border = "rounded",
        width = function()
          return math.floor(vim.o.columns * 0.8)
        end,
        height = function()
          return math.floor(vim.o.lines * 0.7)
        end,
        winblend = 30,
      },
    })

    -- 额外添加一个专门的浮动终端快捷键（确保生效）
    vim.keymap.set({"n", "t"}, "<leader>ft", "<cmd>ToggleTerm direction=float<CR>", {
      desc = "Toggle floating terminal"
    })
  end,
}
