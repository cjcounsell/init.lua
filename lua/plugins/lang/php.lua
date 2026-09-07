return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "php" } },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        laravel_lsp = {
          enabled = true,
          cmd = { "laravel-lsp" },
          filetypes = { "php", "blade" },
          root_markers = { "artisan", "composer.json", ".git" },
        },
        phpactor = {
          enabled = false,
        },
        intelephense = {
          enabled = true,
        },
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "pint",
      },
    },
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        php = { "pint" },
      },
    },
  },
}
