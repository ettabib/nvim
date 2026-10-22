return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    lazy = false,
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    -- NvChad v2.5 (ensure_installed, textobjects module) targets the frozen
    -- `master` API; the `main` rewrite ignores these opts and installs nothing.
    branch = "master",
    dependencies = { { "nvim-treesitter/nvim-treesitter-textobjects", branch = "master" } },
    opts = function(_, opts)
      opts.ensure_installed = vim.list_extend(opts.ensure_installed or {}, {
        "c",
        "cpp",
        "cmake",
        "python",
        "bash",
        "json",
        "yaml",
        "toml",
        "markdown",
        "markdown_inline",
        "doxygen",
        "comment",
        "rust",
      })
      opts.textobjects = {
        select = {
          enable = true,
          lookahead = true,
          keymaps = {
            ["af"] = "@function.outer",
            ["if"] = "@function.inner",
            ["ac"] = "@class.outer",
            ["ic"] = "@class.inner",
            ["aa"] = "@parameter.outer",
            ["ia"] = "@parameter.inner",
            ["a/"] = "@comment.outer",
            ["i/"] = "@comment.outer",
          },
        },
        move = {
          enable = true,
          set_jumps = true,
          goto_next_start = {
            ["]f"] = "@function.outer",
            ["]m"] = "@class.outer",
            ["]a"] = "@parameter.inner",
          },
          goto_next_end = {
            ["]F"] = "@function.outer",
            ["]M"] = "@class.outer",
          },
          goto_previous_start = {
            ["[f"] = "@function.outer",
            ["[m"] = "@class.outer",
            ["[a"] = "@parameter.inner",
          },
          goto_previous_end = {
            ["[F"] = "@function.outer",
            ["[M"] = "@class.outer",
          },
        },
      }
      return opts
    end,
  },

  {
    "nvim-telescope/telescope.nvim",
    opts = function(_, opts)
      opts.defaults = opts.defaults or {}
      opts.defaults.layout_strategy = "horizontal"
      opts.defaults.layout_config = vim.tbl_deep_extend("force", opts.defaults.layout_config or {}, {

        horizontal = {
          preview_width = 0.45,
          prompt_position = "top",
        },

        vertical = {
          width = 0.95,
          height = 0.95,
        },

        width = 0.98,
        height = 0.95,

      })
      opts.defaults.file_ignore_patterns = {
        "build/",
        "build%-debug/",
        "build%-release/",
        "build%-asan/",
        "build%-tsan/",
        "build%-pgo/",
        "cmake%-build%-",
        "bin/",
        "thirdparty/",
        "%.o$",
        "%.a$",
        "%.so$",
        "node_modules/",
        "%.git/",
      }
      opts.defaults.vimgrep_arguments = {
        "rg",
        "--color=never",
        "--no-heading",
        "--with-filename",
        "--line-number",
        "--column",
        "--smart-case",
        "--hidden",
        "--glob",
        "!.git/",
      }
      -- Debian/Ubuntu install fd as `fdfind`; other distros as `fd`. If neither
      -- exists, leave find_command unset so Telescope falls back to its rg-based
      -- default instead of crashing with "fd: Executable not found".
      local fd = (vim.fn.executable("fd") == 1 and "fd")
        or (vim.fn.executable("fdfind") == 1 and "fdfind")
        or nil
      opts.pickers = vim.tbl_deep_extend("force", opts.pickers or {}, {
        find_files = {
          find_command = fd and { fd, "--type", "f", "--hidden", "--exclude", ".git" } or nil,
        },
      })
      return opts
    end,
  },
}
