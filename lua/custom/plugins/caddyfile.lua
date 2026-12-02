---@module 'lazy'
---@type LazySpec
return {
  {
    'nvim-treesitter/nvim-treesitter',
    init = function()
      -- Map Caddyfile filenames to the 'caddy' filetype
      vim.filetype.add({
        filename = {
          ['Caddyfile'] = 'caddy',
        },
        pattern = {
          ['Caddyfile.*'] = 'caddy',
          ['.*%.caddyfile'] = 'caddy',
        },
      })

      -- Register 'caddy' parser for both 'caddy' and 'caddyfile' filetypes
      vim.treesitter.language.register('caddy', 'caddy')
      vim.treesitter.language.register('caddy', 'caddyfile')

      -- Set commentstring and tab width for Caddyfiles
      vim.api.nvim_create_autocmd('FileType', {
        pattern = { 'caddy', 'caddyfile' },
        callback = function()
          vim.bo.commentstring = '# %s'
          vim.bo.tabstop = 4
          vim.bo.shiftwidth = 4
          vim.bo.softtabstop = 4
        end,
      })
    end,
  },
}
