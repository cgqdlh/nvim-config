return {
  "snacks.nvim",
  opts = function(_, opts)
    opts.scroll = { enabled = false } -- 只修改 scroll 配置
    return opts
  end,
}
