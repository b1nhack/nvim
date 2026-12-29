return {
  "WhoIsSethDaniel/mason-tool-installer.nvim",
  event = "VeryLazy",
  dependencies = { "mason.nvim" },

  opts = {
    ensure_installed = {
      -- LSP
      "clangd",

      -- Formatter
      "black",
      "clang-format",
      "prettier",
      "shfmt",
    },

    debounce_hours = 24,
  },
}
