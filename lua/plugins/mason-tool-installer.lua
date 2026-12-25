return {
  "WhoIsSethDaniel/mason-tool-installer.nvim",
  event = "VeryLazy",
  dependencies = { "mason.nvim" },

  opts = {
    ensure_installed = {
      -- LSP
      "clangd",
      "python-lsp-server",

      -- Formatter
      "black",
      "clang-format",
      "prettier",
      "shfmt",
    },

    debounce_hours = 24,
  },
}
