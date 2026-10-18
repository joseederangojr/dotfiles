return {
  { -- Autoformat
    'stevearc/conform.nvim',
    dependencies = {
      'williamboman/mason.nvim',
      {
        'WhoIsSethDaniel/mason-tool-installer.nvim',
        opts = {
          ensure_installed = {
            'pint',
            'php-cs-fixer',
            'prettierd',
            'biome',
            'stylua',
            'easy-coding-standard',
            'tombi',
            'goimports',
          },
          automatic_installation = true,
          quiet_mode = true,
        },
      },
    },
    event = { 'BufWritePre' },
    cmd = { 'ConformInfo' },
    keys = {
      {
        '<leader>bf',
        function()
          require('conform').format { async = true, lsp_format = 'fallback' }
        end,
        mode = 'n',
        desc = '[B]uffer [F]ormat',
      },
      {
        '<leader>tf',
        function()
          vim.b.disable_autoformat = not vim.b.disable_autoformat
          vim.notify('Autoformat ' .. (vim.b.disable_autoformat and 'disabled' or 'enabled'), vim.log.levels.INFO)
        end,
        mode = 'n',
        desc = '[T]oggle auto[F]ormat',
      },
    },
    opts = {
      format_on_save = function(bufnr)
        if vim.b.disable_autoformat then
          return
        end
        -- Disable "format_on_save lsp_fallback" for languages that don't
        -- have a well standardized coding style. You can add additional
        -- languages here or re-enable it for the disabled ones.
        local disable_filetypes = { c = true, cpp = true }
        if disable_filetypes[vim.bo[bufnr].filetype] then
          return nil
        else
          return {
            timeout_ms = 500,
            lsp_format = 'fallback',
          }
        end
      end,
      formatters_by_ft = {
        lua = { 'stylua' },
        go = { 'goimports' },
        php = { 'mago', 'pint', 'php-cs-fixer', stop_after_first = true },
        javascript = { 'biome', 'prettierd', stop_after_first = true },
        typescript = { 'biome', 'prettierd', stop_after_first = true },
        json = { 'prettierd', stop_after_first = true },
        html = { 'prettierd' },
      },
      formatters = {
        mago = {
          command = 'mago',
          stdin = true,
          args = { 'format', '--stdin-input' },
          cwd = require('conform.util').root_file { 'mago.toml' },
          require_cwd = true,
        },
        pint = {
          cwd = require('conform.util').root_file { 'pint.json' },
          require_cwd = true,
        },
        biome = {
          require_cwd = true,
        },
        ['easy-coding-standard'] = {
          require_cwd = true,
        },
      },
    },
  },
}
-- vim: ts=2 sts=2 sw=2 et
