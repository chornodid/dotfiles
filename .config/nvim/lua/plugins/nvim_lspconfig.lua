return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- rubocop is enabled via ruby-lsp
        rubocop = false,
        -- ruby-lsp must run on the project's Ruby, so take it from PATH, not Mason
        ruby_lsp = { mason = false },
      },
    },
  },
}
