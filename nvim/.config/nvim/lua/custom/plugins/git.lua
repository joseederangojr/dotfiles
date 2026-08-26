return {
  {
    'NeogitOrg/neogit',
    lazy = true,
    dependencies = {
      'nvim-lua/plenary.nvim', -- required
      'sindrets/diffview.nvim',
      'folke/snacks.nvim',
    },
    cmd = 'Neogit',
    keys = {
      { '<leader>g', desc = '+[G]it' },
      { '<leader>gg', '<cmd>Neogit<cr>', desc = 'Neogit UI' },
    },
  },
  {
    'ThePrimeagen/git-worktree.nvim',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-telescope/telescope.nvim',
    },
    event = 'VeryLazy',
    config = function()
      require('git-worktree').setup {}
      require('telescope').load_extension 'git_worktree'
    end,
    keys = {
      {
        '<leader>gw',
        function()
          require('telescope').extensions.git_worktree.git_worktrees()
        end,
        desc = 'Worktree: switch',
      },
      {
        '<leader>gA',
        function()
          require('telescope').extensions.git_worktree.create_git_worktree()
        end,
        desc = 'Worktree: add',
      },
      {
        '<leader>gW',
        function()
          local root = vim.fn.systemlist('git rev-parse --show-toplevel')[1]
          if root and root ~= '' then
            vim.cmd('cd ' .. vim.fn.fnameescape(root))
          end
        end,
        desc = 'Worktree: back to root',
      },
    },
  },
}
