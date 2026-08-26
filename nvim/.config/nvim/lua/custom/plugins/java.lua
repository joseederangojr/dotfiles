local java_filetypes = { 'java' }

local root_markers = {
  '.git',
  'mvnw',
  'gradlew',
  'pom.xml',
  'build.gradle',
  'build.gradle.kts',
  'settings.gradle',
  'settings.gradle.kts',
}

local function find_root(fname)
  if vim.fs and vim.fs.root then
    return vim.fs.root(fname, root_markers)
  end
  return require('jdtls.setup').find_root(root_markers)
end

local function get_mason_package_path(pkg_name)
  local ok_registry, registry = pcall(require, 'mason-registry')
  if not ok_registry then
    return nil
  end

  local ok_pkg, pkg = pcall(registry.get_package, pkg_name)
  if not ok_pkg or not pkg:is_installed() then
    return nil
  end

  return pkg:get_install_path()
end

local function get_jdtls_bundles()
  local bundles = {}

  local java_debug_path = get_mason_package_path 'java-debug-adapter'
  if java_debug_path then
    vim.list_extend(bundles, vim.fn.glob(java_debug_path .. '/extension/server/com.microsoft.java.debug.plugin-*.jar', false, true))
  end

  local java_test_path = get_mason_package_path 'java-test'
  if java_test_path then
    vim.list_extend(bundles, vim.fn.glob(java_test_path .. '/extension/server/*.jar', false, true))
  end

  return vim.tbl_filter(function(path)
    return path and path ~= ''
  end, bundles)
end

return {
  {
    'mfussenegger/nvim-jdtls',
    ft = java_filetypes,
    dependencies = { 'mfussenegger/nvim-dap', 'folke/which-key.nvim' },
    config = function()
      local jdtls = require 'jdtls'

      local jdtls_bin = vim.fn.exepath 'jdtls'
      if jdtls_bin == '' then
        jdtls_bin = 'jdtls'
      end

      local jdtls_cmd = { jdtls_bin }
      local jdtls_path = get_mason_package_path 'jdtls'
      local lombok_jar = jdtls_path and (jdtls_path .. '/lombok.jar') or nil
      if lombok_jar and vim.fn.filereadable(lombok_jar) == 1 then
        table.insert(jdtls_cmd, '--jvm-arg=-javaagent:' .. lombok_jar)
      end

      local bundles = get_jdtls_bundles()

      local ok_dap, dap = pcall(require, 'dap')
      if ok_dap then
        dap.configurations.java = dap.configurations.java or {}
        table.insert(dap.configurations.java, {
          type = 'java',
          request = 'attach',
          name = 'Debug (Attach) - Remote',
          hostName = '127.0.0.1',
          port = 5005,
        })
      end

      local function attach_jdtls(bufnr)
        bufnr = bufnr or vim.api.nvim_get_current_buf()
        local fname = vim.api.nvim_buf_get_name(bufnr)
        local root_dir = find_root(fname)
        if not root_dir or root_dir == '' then
          return
        end

        local project_name = vim.fs.basename(root_dir)
        local cache_dir = vim.fn.stdpath 'cache' .. '/jdtls/' .. project_name
        local config_dir = cache_dir .. '/config'
        local workspace_dir = cache_dir .. '/workspace'

        vim.fn.mkdir(config_dir, 'p')
        vim.fn.mkdir(workspace_dir, 'p')

        local capabilities = nil
        local ok_blink, blink = pcall(require, 'blink.cmp')
        if ok_blink then
          capabilities = blink.get_lsp_capabilities()
        end

        jdtls.start_or_attach {
          cmd = vim.list_extend(vim.deepcopy(jdtls_cmd), {
            '-configuration',
            config_dir,
            '-data',
            workspace_dir,
          }),
          root_dir = root_dir,
          init_options = {
            bundles = bundles,
          },
          capabilities = capabilities,
          settings = {
            java = {
              inlayHints = {
                parameterNames = {
                  enabled = 'all',
                },
              },
            },
          },
          on_attach = function(client, attached_bufnr)
            if client.name ~= 'jdtls' then
              return
            end

            local map = function(mode, lhs, rhs, desc)
              vim.keymap.set(mode, lhs, rhs, { buffer = attached_bufnr, desc = desc })
            end

            map('n', '<leader>co', jdtls.organize_imports, 'Java: Organize Imports')
            map('n', '<leader>cgs', jdtls.super_implementation, 'Java: Goto Super')
            map('n', '<leader>cxv', jdtls.extract_variable_all, 'Java: Extract Variable')
            map('n', '<leader>cxc', jdtls.extract_constant, 'Java: Extract Constant')
            map('x', '<leader>cxm', function()
              jdtls.extract_method(true)
            end, 'Java: Extract Method')
            map('x', '<leader>cxv', function()
              jdtls.extract_variable_all(true)
            end, 'Java: Extract Variable')
            map('x', '<leader>cxc', function()
              jdtls.extract_constant(true)
            end, 'Java: Extract Constant')

            local ok_jdtls_dap, jdtls_dap = pcall(require, 'jdtls.dap')
            if ok_jdtls_dap and #bundles > 0 then
              jdtls.setup_dap { hotcodereplace = 'auto' }
              pcall(jdtls_dap.setup_dap_main_class_configs)

              map('n', '<leader>tt', jdtls_dap.test_class, 'Java: Run Test Class')
              map('n', '<leader>tr', jdtls_dap.test_nearest_method, 'Java: Run Nearest Test')
              map('n', '<leader>tT', jdtls_dap.pick_test, 'Java: Pick Test')
            end
          end,
        }
      end

      local group = vim.api.nvim_create_augroup('custom-java-jdtls', { clear = true })
      vim.api.nvim_create_autocmd('FileType', {
        group = group,
        pattern = java_filetypes,
        callback = function(args)
          attach_jdtls(args.buf)
        end,
      })

      attach_jdtls(0)
    end,
  },
}
