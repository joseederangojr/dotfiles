return {
  {
    'sainnhe/everforest',
    lazy = false,
    priority = 1000,
    config = function()
      vim.o.termguicolors = true
      vim.g.everforest_background = 'medium'
      vim.g.everforest_disable_terminal_colors = 1
      vim.g.everforest_better_performance = 1
      vim.g.everforest_ui_contrast = 'low'
      vim.cmd.colorscheme 'everforest'
    end,
  },
}
-- vim: ts=2 sts=2 sw=2 et
