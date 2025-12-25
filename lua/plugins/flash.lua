-- 恢复 vim 普通模式下 s 键的原始逻辑（替换字符）
-- LazyVim 默认将 s 键映射给了 flash.nvim 插件
return {
  "folke/flash.nvim",
  enabled = true,
  opts = {
    -- 禁用 s 键映射，恢复 vim 原始的替换字符功能
    modes = {
      char = {
        enabled = false,
        keys = { "f", "F", "t", "T" },
      },
    },
  },
  keys = {
    -- 禁用默认的 s 键映射
    { "s", mode = { "n", "x", "o" }, false },
    -- 可以保留其他 flash 功能，比如 S
    { "S", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
  },
}