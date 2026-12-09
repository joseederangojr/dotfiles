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
      { '<leader>gP', ':!git pull origin<cr>', desc = 'Git [P]ull' },
      { '<leader>gp', ':!git push origin<cr>', desc = 'Git [p]ush' },
    },
  },
}
