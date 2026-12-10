require "nvchad.mappings"

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")


-- add yours here

vim.keymap.set("n", "<leader>fW", function()
  require("telescope.builtin").live_grep({
    additional_args = { "--no-ignore", "--hidden" }
  })
end, { desc = "Live grep (all files)" })

-- start python debugger
local dap = require "dap"
map("n", "<F5>", dap.continue, { desc = "DAP continue" })
map("n", "<leader>dc", dap.continue, { desc = "DAP continue" })

map("n", "<F10>", dap.step_over, { desc = "DAP step over" })
map("n", "<leader>do", dap.step_over, { desc = "DAP step over" })

map("n", "<F11>", dap.step_into, { desc = "DAP step into" })
map("n", "<leader>di", dap.step_into, { desc = "DAP step into" })

map("n", "<F12>", dap.step_out, { desc = "DAP step out" })
map("n", "<leader>dO", dap.step_out, { desc = "DAP step out" })

map("n", "<leader>db", dap.toggle_breakpoint, { desc = "DAP toggle breakpoint" })
-- end python debugger
