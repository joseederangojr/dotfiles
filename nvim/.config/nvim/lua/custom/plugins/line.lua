return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  opts = {
    sections = {
      lualine_b = {
        function()
          local git_file = vim.fn.findfile('.git', '.;')
          if git_file == '' then
            return ''
          end

          local git_path = vim.fn.fnamemodify(git_file, ':p')
          if vim.fn.isdirectory(git_path) == 1 then
            return ' main'
          end

          local first = vim.fn.readfile(git_path)[1] or ''
          local worktree = first:match('/%.git/worktrees/([^/]+)')
          if worktree and worktree ~= '' then
            return ' ' .. worktree
          end

          return ' main'
        end,
        'branch',
      },
    },
  },
}
