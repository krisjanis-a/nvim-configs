local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    python = { "ruff_format" },
    css = { "prettier" },
    html = { "prettier" },
    json = { "prettier" },
    markdown = { "prettier" },
    typescript = { "prettier" },
    javascript = { "prettier" }
  },

  formatters = {
    prettier = {
      -- bypass .gitignore so dotfiles/ignored files still get formatted;
      -- .prettierignore is still respected
      prepend_args = { "--ignore-path", ".prettierignore" },
    },
  },

  -- format_on_save = {
  --   -- These options will be passed to conform.format()
  --   timeout_ms = 500,
  --   lsp_fallback = true,
  -- },
}

return options
