return {
  "saghen/blink.cmp",
  opts = function(_, opts)
    opts.completion = opts.completion or {}

    opts.completion.menu = opts.completion.menu or {}
    opts.completion.menu.auto_show = false -- 关闭自动提示

    opts.completion.list = opts.completion.list or {}
    opts.completion.list.selection = {
      preselect = false, -- 关闭提示触发时预选
      auto_insert = false, -- 关闭提示自动插入
    }

    opts.keymap = opts.keymap or {}
    -- 删除默认快捷键
    opts.keymap["<C-Space>"] = false
    opts.keymap["<C-n>"] = false

    -- 添加快捷键
    opts.keymap["<Tab>"] = { "select_next", "snippet_forward", "fallback" }
    -- opts.keymap["<A-m>"] = { "show", "show_documentation", "hide_documentation", "fallback" }
    opts.keymap["<A-m>"] = {
      function(cmp)
        if cmp.is_visible() then
          cmp.hide()
        else
          cmp.show()
          cmp.show_documentation()
          cmp.hide_documentation()
        end
      end,
    }
  end,
}
