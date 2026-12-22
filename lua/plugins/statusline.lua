return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  dependencies = {
    "Mirsmog/real-icons.nvim",
  },
  config = function()
    local lualine = require "lualine"
    local real_icons = require "real-icons.integrations.lualine"

    local config = {
      options = {
        globalstatus = true,
        icons_enabled = true,
        theme = "auto",
        refresh = { statusline = 1000 },
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch" },
        lualine_c = {
          {
            real_icons.component,
            padding = { left = 1, right = 0 },
          },
          {
            "filename",
            path = 0,
            file_status = true,
            symbols = {
              modified = "●",
              readonly = "󰌾",
              unnamed = "[No Name]",
            },
          },
        },
        lualine_x = { "diagnostics" },
        lualine_y = { "progress" },
        lualine_z = {
          "location",
          {
            function()
              return os.date "%H:%M:%S"
            end,
            icon = "",
          },
        },
      },
      inactive_sections = {
        lualine_c = { "filename" },
        lualine_x = { "location" },
      },
      extensions = { "neo-tree", "toggleterm" },
    }

    lualine.setup(config)
  end,
}
