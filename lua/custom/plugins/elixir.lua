---@module 'lazy'
---@type LazySpec
return {
  {
    -- The Elixir language server (`elixirls` in nvim-lspconfig) is installed
    -- globally via mise (`aqua:elixir-lsp/elixir-ls`). elixir-ls activates mise
    -- itself from Neovim's cwd, so each project's `mise.toml`/`.tool-versions`
    -- supplies the Erlang/Elixir toolchain. See AGENTS.md.
    'neovim/nvim-lspconfig',
    init = function()
      -- `vim.lsp.enable` resolves `lsp/elixirls.lua` from the runtimepath
      -- immediately, so it must run after nvim-lspconfig is loaded. A custom
      -- `init` runs before the plugin loads, hence the one-shot VimEnter hook.
      vim.api.nvim_create_autocmd('VimEnter', {
        once = true,
        callback = function()
          vim.lsp.config('elixirls', {})
          vim.lsp.enable 'elixirls'

          -- Install Elixir parsers here rather than in a second
          -- nvim-treesitter `init`: only the nearest merged spec's `init` runs,
          -- and caddyfile.lua already owns nvim-treesitter's `init`.
          require('nvim-treesitter').install { 'elixir', 'heex', 'eex' }
        end,
      })
    end,
  },
  {
    -- `mix format` handles `.ex`/`.exs` (`.heex` needs a project formatter
    -- plugin, so it is intentionally omitted).
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        elixir = { 'mix' },
      },
    },
  },
}
