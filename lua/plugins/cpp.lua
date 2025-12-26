return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {
          -- any clangd flags can go here
          cmd = { "clangd", "--background-index" },
        },
      },
    },
  },
  {
      "stevearc/conform.nvim",
      opts = {
      formatters_by_ft = {
        cpp = { "clang_format" },
        c = { "clang_format" },
      },
      format_on_save = {
        timeout_ms = 1000,
        lsp_fallback = true,
      },
    },
  },
}
