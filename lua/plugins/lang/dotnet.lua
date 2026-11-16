return {
  {
    "GustavEikaas/easy-dotnet.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "folke/snacks.nvim" },
    config = function()
      local dotnet = require("easy-dotnet")
      dotnet.setup({
        lsp = {
          enabled = true,
        },
        debugger = {
          bin_path = require("lazyvim.util.root").realpath("~/.local/share/nvim/mason/bin/netcoredbg"),
          auto_register_dap = true,
        },
        picker = "snacks",
        auto_bootstrap_namespace = {
          type = "file_scoped",
        },
      })

      require("easy-dotnet.netcoredbg").register_dap_variables_viewer()
    end,
  },

  -- Disable Omnisharp from LazyVim dotnet extra (using Roslyn LSP from easy-dotnet instead)
  { "neovim/nvim-lspconfig", opts = { servers = { omnisharp = { enabled = false } } } },
}
