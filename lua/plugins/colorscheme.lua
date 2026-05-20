return {
  {
    "bjarneo/aether.nvim",
    branch = "v2",
    priority = 1000,
    lazy = false,
    opts = {
      transparent = true,
      colors = {
        bg = "#1B1B1B",
        bg_dark = "#1B1B1B",
        bg_highlight = "#323232",
        fg = "#efebdc",
        fg_dark = "#C0AF7F",
        comment = "#817f68",

        red = "#F44336",
        orange = "#e67e22",
        yellow = "#a99b7a",
        green = "#e75a50",
        cyan = "#6d6d6d",
        blue = "#e58980",
        purple = "#9683a1",
        magenta = "#77838a",
      },
      on_highlights = function(hl, c)
        hl.CursorLine = { bg = c.bg_highlight }
        hl.Visual = { bg = "#e75a50", fg = "#1B1B1B", bold = true }
        hl.LazySelection = { bg = "#e75a50", fg = "#1B1B1B", bold = true }
        
        hl.LspReferenceText  = { bg = c.bg_highlight, underline = true }
        hl.LspReferenceRead  = { bg = c.bg_highlight, underline = true }
        hl.LspReferenceWrite = { bg = c.bg_highlight, underline = true, bold = true }

        hl["@boolean"] = { fg = c.orange, bold = true }
        hl["@constant"] = { fg = c.orange }
        hl["@constant.builtin"] = { fg = c.orange }
        hl["@keyword.function"] = { fg = c.purple, bold = true }
        hl["@function"] = { fg = c.blue }
        hl["@module"] = { fg = c.purple }
        hl["@property"] = { fg = c.cyan }
        hl["@type.builtin"] = { fg = c.yellow }
        hl["@string"] = { fg = c.green }
        hl["@keyword"] = { fg = c.purple }
        hl["@variable"] = { fg = c.fg }

        hl.WinSeparator = { fg = "#323232" }
        hl.VertSplit = { fg = "#323232" }

        hl["@lsp.type.parameter"] = { fg = c.fg, italic = true }
        hl["@lsp.type.variable"] = { fg = c.fg }
        hl["@lsp.type.boolean"] = { fg = c.orange, bold = true }
      end,
    },
    config = function(_, opts)
      -- require("aether").setup(opts)
      -- require("aether.hotreload").setup()
      -- vim.cmd.colorscheme("aether")
    end,
  },
  {
    "sebalfaro/gruvbox-transparent",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = true, -- set to false for a solid background
      variant = "dark", -- "dark" or "light"
    },
    config = function(_, opts)
      require("gruvbox-transparent").setup(opts)
      vim.cmd.colorscheme("gruvbox-transparent")
    end,
  },
  {
    "folke/tokyonight.nvim",
    lazy = false,
    opts = {
      terminal_colors = false,
      style = "night",
      priority = 1000,
      transparent = true,
      styles = {

        -- floats = "transparent",
        -- floats = "#8be8a2",
        sidebars = "#1a1b26",
        -- floats = "#1a1b26",
        -- comments = { italic = true },
      },
      on_highlights = function(hl, c)
        hl.WinSeparator = { fg = c.purple }
        hl.WinSeparator = { fg = "#3b4261" }
        hl.WinSeparator = { fg = "#394b70" }
      end,
    },
  },
  {
    "webhooked/kanso.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("kanso").setup({
        compile = false,
        undercurl = true,
        commentStyle = { italic = true },
        functionStyle = {},
        keywordStyle = { italic = true },
        statementStyle = {},
        typeStyle = {},
        disableItalics = false,
        transparent = false,
        dimInactive = false,
        terminalColors = true,
        colors = {
          palette = {},
          theme = { zen = {}, pearl = {}, ink = {}, all = {} },
        },
        overrides = function(colors)
          return {}
        end,
        theme = "zen",
        background = {
          dark = "zen",
          light = "pearl",
        },
      })
      -- vim.cmd("colorscheme kanso")
    end,
  },
  {
    "theamallalgi/zitchdog",
    lazy = false,
    priority = 1000,
    config = function()
      require("zitchdog").setup({
        transparent_bg = true, -- a boolean to toggle transparent background
        variant = "grape", -- the default colorscheme
        italic_comments = true, -- a boolean to toggle italic comments
        colors = {}, -- a table of colors to override the default palette
      })
    end,
  },
  -- {
  --   "darianmorat/gruvdark.nvim",
  --   lazy = false,
  --   priority = 1000,
  --   opts = {
  --     transparent = true,
  --   },
  -- },
  -- {
  --   "kuri-sun/yoda.nvim",
  --   opts = {
  --     transparent_background = true,
  --   },
  -- },
  -- {
  --   "https://gitlab.com/motaz-shokry/gruvbox.nvim",
  --   name = "gruvbox",
  --   priority = 1000,
  --   config = function()
  --     require("gruvbox").setup({
  --       variant = "hard", -- auto, hard, medium, soft, light
  --       dark_variant = "hard", -- hard, medium, soft
  --       enable = {
  --         terminal = true,
  --         legacy_highlights = true, -- Improve compatibility for previous versions of Neovim
  --         migrations = true, -- Handle deprecated options automatically
  --         devicons = true, -- Theming devicons with gruvbox
  --         lualine = false,
  --       },
  --
  --       styles = {
  --         bold = true,
  --         italic = true,
  --         transparency = true,
  --       },
  --     })
  --
  --     vim.cmd("colorscheme gruvbox-hard")
  --   end,
  -- },
}
