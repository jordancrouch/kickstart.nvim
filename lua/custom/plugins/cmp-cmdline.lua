return {
  {
    'hrsh7th/cmp-cmdline',
    event = 'CmdlineEnter',
    dependencies = {
      'hrsh7th/nvim-cmp',
      'hrsh7th/cmp-path', -- optional, for :e ~/file suggestions
      'hrsh7th/cmp-buffer', -- needed for `/` search
    },
    config = function()
      local cmp = require 'cmp'

      -- `/` search completion
      cmp.setup.cmdline('/', {
        mapping = cmp.mapping.preset.cmdline(),
        sources = {
          { name = 'buffer' },
        },
      })

      -- `:` command-line completion
      cmp.setup.cmdline(':', {
        mapping = cmp.mapping.preset.cmdline(),
        sources = cmp.config.sources({
          { name = 'path' },
        }, {
          { name = 'cmdline' },
        }),
      })
    end,
  },
}
