---@module 'lazy'
---@type LazySpec
return {
  {
    'akinsho/toggleterm.nvim',
    version = '*',
    config = function()
      require('toggleterm').setup {
        size = 25,
        open_mapping = { [[<c-\>]] }, -- Shortcut to toggle: Ctrl + Backslash
        direction = 'float', -- This makes it a floating window
        float_opts = {
          border = 'curved', -- Use 'single' or 'shadow' for monochrome
          winblend = 0,
        },
        start_in_insert = true,
        on_create = function(term)
          local cmd = 'export NVIM_TERM_ID=' .. term.id .. ' && clear\13'
          vim.api.nvim_chan_send(term.job_id, cmd)
        end,
      }
      vim.keymap.set('n', '<leader>t1', '<cmd>1ToggleTerm<cr>', { desc = '[T]erminal [1]' })
      vim.keymap.set('n', '<leader>t2', '<cmd>2ToggleTerm<cr>', { desc = '[T]erminal [2]' })
      vim.keymap.set('n', '<leader>t3', '<cmd>3ToggleTerm<cr>', { desc = '[T]erminal [3]' })

      -- Custom Terminal configuration for agy
      local Terminal = require('toggleterm.terminal').Terminal
      local agy_term = Terminal:new {
        cmd = 'agy',
        id = 9, -- Use a separate terminal ID to avoid interfering with terminal 1
        direction = 'float',
        close_on_exit = true,
        float_opts = {
          border = 'curved',
          winblend = 0,
        },
        start_in_insert = true,
        on_create = function(term) end,
        on_open = function(term)
          vim.cmd 'startinsert!'
          -- <Esc> for agy, <A-Esc> for normal mode
          vim.keymap.set('t', '<Esc>', '<Esc>', { buffer = term.bufnr, nowait = true })
          vim.keymap.set('t', '<A-Esc>', [[<C-\><C-n>]], { buffer = term.bufnr, nowait = true })
        end,
      }

      local function toggle_agy()
        agy_term.dir = vim.fn.getcwd()
        agy_term:toggle()
      end

      -- Toggle shortcut
      vim.keymap.set('n', '<leader>agy', toggle_agy, { desc = '[A]nti[g]ravit[y] CLI' })
    end,
  },
}
