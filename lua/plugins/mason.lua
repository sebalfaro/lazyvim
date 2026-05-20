return {
  -- Mason: solo configuración (NO ensure_installed acá en LazyVim)
  {
    "mason-org/mason.nvim",
    opts = {
      ui = { border = "rounded" },
    },
  },

  -- LSP servers (solo nombres lspconfig)
  {
    "mason-org/mason-lspconfig.nvim",

    dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
    opts = {
      ensure_installed = {

        "lua_ls",
        "rust_analyzer",
        "pyright",
        "tailwindcss",
        "cssls",
        "html",
        "jdtls",
        "emmet_ls",
        "intelephense",
        "dockerls",
        "yamlls",
      },
      automatic_installation = true,
    },

  },

  -- Tools (formatters/linters/debuggers) - instala sin pisarse
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = {
      ensure_installed = {
        "stylua",
        "shellcheck",
        "shfmt",

        "black",
        "flake8",

        "debugpy",
        "mypy",
        "ruff",

        "prettier",
        "prettierd",
        "js-debug-adapter",

        "phpcs",
        "php-cs-fixer",
        "pretty-php",

        "docker-compose-language-service",
        "dockerfile-language-server",
        "yaml-language-server",

        "sql-formatter",

        "markdownlint",

        "marksman",

        "markdown-toc",

        "xmlformatter",
        "fixjson",
      },
      auto_update = false,
      run_on_start = true,
      start_delay = 1000, -- 1s: evita race conditions al iniciar
      debounce_hours = 24,
    },
  },
}
