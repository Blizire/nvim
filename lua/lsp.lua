-- Native LSP clients. The server executables must be available on PATH,
-- for example by starting Neovim from the same nix-shell as the project.

vim.lsp.config('lua_ls', {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
  root_markers = { { '.luarc.json', '.luarc.jsonc' }, '.git' },
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      workspace = {
        checkThirdParty = false,
        library = { vim.env.VIMRUNTIME .. '/lua' },
      },
    },
  },
})

vim.lsp.config('rust_analyzer', {
  cmd = { 'rust-analyzer' },
  filetypes = { 'rust' },
  root_markers = { 'Cargo.toml', '.git' },
})

vim.lsp.config('clangd', {
  cmd = { 'clangd' },
  filetypes = { 'c', 'cpp' },
  root_markers = { 'compile_commands.json', '.clangd', '.git' },
})

-- ty's language-server subcommand is `ty server`.
vim.lsp.config('ty', {
  cmd = { 'ty', 'server' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'requirements.txt', 'setup.py', '.git' },
})

vim.lsp.enable({ 'lua_ls', 'rust_analyzer', 'clangd', 'ty' })

vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  float = { border = 'rounded', source = true },
})

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspAttach', { clear = true }),
  desc = 'Buffer-local LSP keymaps',
  callback = function(args)
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition,
      { buffer = args.buf, desc = 'LSP go to definition' })
    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration,
      { buffer = args.buf, desc = 'LSP go to declaration' })
    vim.keymap.set('n', '<leader>lh', vim.lsp.buf.hover,
      { buffer = args.buf, desc = 'LSP hover' })
    vim.keymap.set('n', '<leader>lr', vim.lsp.buf.references,
      { buffer = args.buf, desc = 'LSP references' })
    vim.keymap.set('n', '<leader>li', vim.lsp.buf.implementation,
      { buffer = args.buf, desc = 'LSP implementations' })
    vim.keymap.set('n', '<leader>ln', vim.lsp.buf.rename,
      { buffer = args.buf, desc = 'LSP rename' })
    vim.keymap.set({ 'n', 'v' }, '<leader>la', vim.lsp.buf.code_action,
      { buffer = args.buf, desc = 'LSP code action' })
    vim.keymap.set('n', '<leader>lf', function()
      vim.lsp.buf.format({ bufnr = args.buf })
    end, { buffer = args.buf, desc = 'LSP format buffer' })
  end,
})
