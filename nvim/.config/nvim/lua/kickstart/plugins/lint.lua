return {

  { -- Linting
    'mfussenegger/nvim-lint',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      local lint = require 'lint'

      local function has_root_file(bufnr, filenames)
        local path = vim.api.nvim_buf_get_name(bufnr)
        local start = path ~= '' and vim.fs.dirname(path) or vim.loop.cwd()
        return vim.fs.find(filenames, { path = start, upward = true })[1] ~= nil
      end

      local severities = {
        error = vim.diagnostic.severity.ERROR,
        warning = vim.diagnostic.severity.WARN,
        note = vim.diagnostic.severity.INFO,
        help = vim.diagnostic.severity.HINT,
      }

      lint.linters.mago = {
        cmd = 'mago',
        args = { '--colors=never', 'lint', '--reporting-format=short' },
        append_fname = true,
        stdin = false,
        ignore_exitcode = true,
        parser = require('lint.parser').from_pattern(
          '[^:]+:(%d+):(%d+):%s?(%l+)%[([%w-]+)%]:%s?(.+)',
          { 'lnum', 'col', 'severity', 'code', 'message' },
          severities,
          { ['source'] = 'mago' }
        ),
      }

      lint.linters_by_ft = {
        go = { 'golangcilint' },
      }

      -- To allow other plugins to add linters to require('lint').linters_by_ft,
      -- instead set linters_by_ft like this:
      -- lint.linters_by_ft = lint.linters_by_ft or {}
      -- lint.linters_by_ft['markdown'] = { 'markdownlint' }
      --
      -- However, note that this will enable a set of default linters,
      -- which will cause errors unless these tools are available:
      -- {
      --   clojure = { "clj-kondo" },
      --   dockerfile = { "hadolint" },
      --   inko = { "inko" },
      --   janet = { "janet" },
      --   json = { "jsonlint" },
      --   markdown = { "vale" },
      --   rst = { "vale" },
      --   ruby = { "ruby" },
      --   terraform = { "tflint" },
      --   text = { "vale" }
      -- }
      --
      -- You can disable the default linters by setting their filetypes to nil:
      -- lint.linters_by_ft['clojure'] = nil
      -- lint.linters_by_ft['dockerfile'] = nil
      -- lint.linters_by_ft['inko'] = nil
      -- lint.linters_by_ft['janet'] = nil
      -- lint.linters_by_ft['json'] = nil
      -- lint.linters_by_ft['markdown'] = nil
      -- lint.linters_by_ft['rst'] = nil
      -- lint.linters_by_ft['ruby'] = nil
      -- lint.linters_by_ft['terraform'] = nil
      -- lint.linters_by_ft['text'] = nil

      -- Create autocommand which carries out the actual linting
      -- on the specified events.
      local lint_augroup = vim.api.nvim_create_augroup('lint', { clear = true })
      vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
        group = lint_augroup,
        callback = function()
          -- Only run the linter in buffers that you can modify in order to
          -- avoid superfluous noise, notably within the handy LSP pop-ups that
          -- describe the hovered symbol using Markdown.
          if not vim.bo.modifiable then
            return
          end

          local bufnr = vim.api.nvim_get_current_buf()
          if vim.bo[bufnr].filetype == 'php' then
            local php_linters = {}

            if has_root_file(bufnr, { 'mago.toml' }) then
              table.insert(php_linters, 'mago')
            else
              vim.diagnostic.reset(lint.get_namespace 'mago', bufnr)
            end

            if has_root_file(bufnr, { 'phpstan.neon', 'phpstan.neon.dist', 'phpstan.dist.neon' }) then
              table.insert(php_linters, 'phpstan')
            else
              vim.diagnostic.reset(lint.get_namespace 'phpstan', bufnr)
            end

            if #php_linters > 0 then
              -- phpantom_lsp diagnostics come from native LSP, not nvim-lint.
              lint.try_lint(php_linters)
            end
            return
          end

          lint.try_lint()
        end,
      })
    end,
  },
}
