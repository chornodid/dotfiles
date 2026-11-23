return {
  {
    "nvim-treesitter/nvim-treesitter",
    -- LazyVim core sets opts_extend = { "ensure_installed" }, so this list is
    -- merged with (not a replacement for) its own list, not the full set of
    -- installed parsers. Only list languages not already in LazyVim core's
    -- default ensure_installed.
    opts = {
      ensure_installed = {
        "ruby",
      },
    },
  },

  -- Split or join treesitter nodes
  {
    "Wansmer/treesj",
    dependencies = { "nvim-treesitter" },
    opts = { use_default_keymaps = false },
    keys = {
      { "<leader>tt", "<Cmd>TSJToggle<CR>", desc = "Treesj: Toggle Node Under Cursor" },
      { "<leader>ts", "<Cmd>TSJSplit<CR>", desc = "Treesj: Split Node Under Cursor" },
      { "<leader>tj", "<Cmd>TSJJoin<CR>", desc = "Treesj: Join Node Under Cursor" },
    },
  },

  -- Navigate/swap treesitter nodes (siblings), regardless of language
  {
    "aaronik/treewalker.nvim",
    opts = { highlight = true },
    keys = {
      { "]n", "<cmd>Treewalker Down<cr>", desc = "Next Node", mode = { "n", "v" } },
      { "[n", "<cmd>Treewalker Up<cr>", desc = "Previous Node", mode = { "n", "v" } },
      { "<leader>rj", "<cmd>Treewalker SwapDown<cr>", desc = "Swap Node Down", mode = { "n", "v" } },
      { "<leader>rk", "<cmd>Treewalker SwapUp<cr>", desc = "Swap Node Up", mode = { "n", "v" } },
    },
  },

  -- which-key group label for the new <leader>r namespace above
  {
    "folke/which-key.nvim",
    opts = {
      spec = {
        { "<leader>r", group = "restructure" },
      },
    },
  },

  -- Sticky context: the module / class / method lines enclosing the cursor
  -- stay pinned at the top of the window.
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = "LazyFile",
    opts = {
      mode = "cursor",
      max_lines = 6,
      multiline_threshold = 3,
      trim_scope = "inner",
    },
    keys = {
      {
        "<leader>ut",
        function()
          local context = require("treesitter-context")
          context.toggle()
          vim.notify((context.enabled() and "Enabled" or "Disabled") .. " Treesitter Context")
        end,
        desc = "Toggle Treesitter Context",
      },
    },
  },
}
