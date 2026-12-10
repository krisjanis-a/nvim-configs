require "nvchad.autocmds"

vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function()
    vim.opt_local.foldmethod = "expr"
    vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
    vim.opt_local.foldenable = false
  end,
})

-- use Kcc... for easier custom command retrieval when executing command

vim.api.nvim_create_user_command("KccBufferFilePathFull", function()
  print(vim.api.nvim_buf_get_name(0))
end, {})

vim.api.nvim_create_user_command("KccLspReload", function()
  vim.cmd("LspStop")
  vim.cmd("LspStart")
end, {})

-- show current line error message in floating dialog
vim.api.nvim_create_user_command("KccLspErrorDialogShow", function()
  vim.diagnostic.open_float()
end, {})

-- copy current line error message to clipboard
vim.api.nvim_create_user_command("KccLspErrorCopy", function()
  local lnum = vim.api.nvim_win_get_cursor(0)[1] - 1
  local diagnostics = vim.diagnostic.get(0, { lnum = lnum })
  if #diagnostics == 0 then
    vim.notify("No diagnostics on current line", vim.log.levels.WARN)
    return
  end
  local messages = {}
  for i, d in ipairs(diagnostics) do
    -- simplified version, no codes: table.insert(messages, d.message)
    table.insert(messages, i .. ". " .. d.message .. (d.code and " [" .. d.code .. "]" or ""))
  end
  local text = table.concat(messages, "\n")
  vim.fn.setreg("+", text)
  vim.notify("Copied: " .. text)
end, {})
