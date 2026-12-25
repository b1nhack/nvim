return {
  {
    "folke/lazydev.nvim",
    ft = "lua", -- only load on lua files

    -- lazydev: lazydev
    ---@type lazydev.Config
    opts = {
      library = {
        -- Load nvim-lspconfig's generated types for `lspconfig.settings.*` annotations.
        { path = "nvim-lspconfig/lua/lspconfig/types/lsp", words = { "lspconfig%.settings%." } },
        { path = "wezterm-types", mods = { "wezterm" } },
        { path = "mini.icons", words = { "MiniIcons" } },
      },
    },
  },
  { -- optional cmp completion source for require statements and module annotations
    "nvim-cmp",
    opts = function(_, opts)
      opts.sources = opts.sources or {}
      table.insert(opts.sources, {
        name = "lazydev",
        group_index = 0, -- set group index to 0 to skip loading LSP completions
      })
    end,
  },
}
