return {
  "saghen/blink.cmp",
  opts = {
    keymap = {
      ["<Esc>"] = {},
      ["<Tab>"] = { "select_next", "fallback" },
      ["<S-Tab>"] = { "select_prev", "fallback" },
    },
  },
}
