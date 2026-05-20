local WIDTH = 0.7
local HEIGHT = 0.9

return {
  "folke/snacks.nvim",
  ---@type snacks.Config
  opts = {
    picker = {
      sources = {
        files = {
          hidden = true,
        },
        explorer = {
          auto_close = true,
          hidden = true,
          ignored = true,
          layout = {
            cycle = false,
            preset = "dropdown",
            layout = {
              width = WIDTH,
              height = HEIGHT,
            },
          },
          win = {
            list = {
              wo = {
                number = true,
                relativenumber = true,
              },
            },
          },
        },

        layout = {
          preset = "default",
          layout = {
            width = 0,
            height = 0,
          },
        },
      },
    },
  },
}
