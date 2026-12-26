return {
  {
    "stevearc/conform.nvim",
    opts = {
      format_on_save = {
        timeout_ms = 500,
        lsp_format = "fallback",
      },

      formatters_by_ft = {
        solidity = { "forge_fmt" },
        rust = { "rustfmt" },
      },

      formatters = {
        forge_fmt = {
          command = "forge",
          args = { "fmt", "--raw", "-" },
          stdin = true,
          cwd = function(ctx)
            return ctx.root
          end,
        },
      },
    },
  },
}
