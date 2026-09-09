-- 禁用 markdown 的 lint（markdownlint 提示太吵），格式化交给 prettier
return {
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft["markdown"] = nil
      opts.linters_by_ft["markdown.mdx"] = nil
    end,
  },
}
