return {
  {'romgrk/barbar.nvim',
    dependencies = {
      'lewis6991/gitsigns.nvim', -- OPTIONAL: for git status
      'nvim-tree/nvim-web-devicons', -- OPTIONAL: for file icons
    },
    init = function() vim.g.barbar_auto_setup = false end,
    opts = {
      letters = 'asdfjkl;ghweruiovnmcxtbqpzgy',
      animation = true,
      highlight_visible = true,
      semantic_letters = true,
      clickable = true,
      focus_on_close = "left",
      insert_at_end = true,
      icons = {
        button = "×",
        modified = { button = "●" },
        diagnostics = {
          [vim.diagnostic.severity.ERROR] = { enabled = true, icon = " " },
          [vim.diagnostic.severity.WARN] = { enabled = true },
        },
        gitsigns = {
          added = { enabled = true, icon = "+" },
          changed = { enabled = true, icon = "~" },
          deleted = { enabled = true, icon = "-" },
        },
    },
    },
    version = '^1.0.0', -- optional: only update when a new 1.x version is released
  },
}
