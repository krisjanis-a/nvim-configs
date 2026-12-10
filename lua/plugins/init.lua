return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  -- {
  -- 	"nvim-treesitter/nvim-treesitter",
  -- 	opts = {
  -- 		ensure_installed = {
  -- 			"vim", "lua", "vimdoc",
  --      "html", "css"
  -- 		},
  -- 	},
  -- },

  {
    "rmagatti/auto-session",
    lazy = false,
    config = function()
      require("auto-session").setup {
        log_level = "error",
        auto_session_suppress_dirs = { "~/", "/" },
        session_lens = { load_on_setup = false },
        pre_restore_cmds = { "set shortmess+=A" },
      }
    end,
  },
  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      live_filter = {
        always_show_folders = false,
      },
    },
  },
  {
    "ActivityWatch/aw-watcher-vim",
    lazy = false, -- must load on startup, not on a command/filetype trigger
    init = function()
      vim.g.aw_hostname = "krish_zBook"
    end,
  },
  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      opts.completion = { autocomplete = false }
      opts.mapping = vim.tbl_extend("force", opts.mapping, {
        ["<C-Space>"] = require("cmp").mapping.complete(),
      })
      return opts
    end,
  },
  {
    "lewis6991/gitsigns.nvim",
    main = "gitsigns",
  },
  {
    "mfussenegger/nvim-dap",
  },
  {
    "mfussenegger/nvim-dap-python",
    ft = "python",
    config = function()
      local pipx_venvs = vim.fn.system("pipx environment --value PIPX_LOCAL_VENVS"):gsub("%s+$", "")
      local debugpy_python = pipx_venvs .. "/debugpy/bin/python"

      if vim.fn.executable(debugpy_python) ~= 1 then
        vim.notify(
          "dap-python: pipx debugpy interpreter not found at " .. debugpy_python .. ", falling back to python3",
          vim.log.levels.WARN
        )
        debugpy_python = "python3"
      end

      require("dap-python").setup(debugpy_python)

      -- keep only "Launch file" so <F5> skips the picker
      local configs = require("dap").configurations.python
      for _, cfg in ipairs(configs) do
        if cfg.name == "file" then
          require("dap").configurations.python = { cfg }
          break
        end
      end
    end,
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    ft = { "markdown" },
    opts = {},
  },
  {
    "rcarriga/nvim-dap-ui",
    lazy = false,
    dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
    config = function()
      local dap, dapui = require "dap", require "dapui"
      dapui.setup()
      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end
    end,
  },
  {
    "https://git.sr.ht/~whynothugo/lsp_lines.nvim",
    event = "LspAttach",
    config = function()
      require("lsp_lines").setup()
      vim.diagnostic.config { virtual_text = false, virtual_lines = true }
    end,
  },
}
