return {
  'romus204/tree-sitter-manager.nvim',
  lazy = false,
  opts = {
    ensure_installed = {
      'bash',
      'diff',
      'html',
      'lua',
      'luadoc',
      'markdown',
      'markdown_inline',
      'query',
      'vim',
      'vimdoc',
      'javascript',
      'typescript',
      'php',
      'json',
      'json5',
      'yaml',
      'http',
      'java',
    },
    auto_install = true,
    highlight = true,
  },
  config = function(_, opts)
    local ok, tsm = pcall(require, 'tree-sitter-manager')
    if not ok then
      return
    end
    tsm.setup(opts)
  end,
}
-- vim: ts=2 sts=2 sw=2 et
