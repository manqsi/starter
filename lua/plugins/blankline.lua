return {
  "lukas-reineke/indent-blankline.nvim",
  enabled = true,
  main = "ibl",
  lazy = false,
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "HiPhish/rainbow-delimiters.nvim",
  },
  config = function()
    local rainbow = {
      { "IblRainbowRed", "#E06C75" },
      { "IblRainbowYellow", "#E5C07B" },
      { "IblRainbowBlue", "#61AFEF" },
      { "IblRainbowOrange", "#D19A66" },
      { "IblRainbowGreen", "#98C379" },
      { "IblRainbowViolet", "#C678DD" },
      { "IblRainbowCyan", "#56B6C2" },
    }

    local highlight = {}
    for _, item in ipairs(rainbow) do
      table.insert(highlight, item[1])
    end

    local function apply_rainbow_highlights()
      for _, item in ipairs(rainbow) do
        vim.api.nvim_set_hl(0, item[1], { fg = item[2] })
      end
    end

    local function apply_ibl_highlights()
      apply_rainbow_highlights()
      for i, item in ipairs(rainbow) do
        vim.api.nvim_set_hl(0, ("@ibl.indent.char.%d"):format(i), { fg = item[2] })
        vim.api.nvim_set_hl(0, ("@ibl.whitespace.char.%d"):format(i), { fg = item[2] })
        vim.api.nvim_set_hl(0, ("@ibl.scope.char.%d"):format(i), { fg = item[2] })
      end
    end

    local hooks = require "ibl.hooks"
    hooks.register(hooks.type.HIGHLIGHT_SETUP, apply_ibl_highlights)
    apply_ibl_highlights()

    vim.g.rainbow_delimiters = {
      highlight = {
        "RainbowDelimiterRed",
        "RainbowDelimiterYellow",
        "RainbowDelimiterBlue",
        "RainbowDelimiterOrange",
        "RainbowDelimiterGreen",
        "RainbowDelimiterViolet",
        "RainbowDelimiterCyan",
      },
      priority = {
        [""] = 200,
      },
    }
    require("ibl").setup {
      indent = { char = "│", highlight = highlight },
      whitespace = { highlight = highlight },
      scope = {
        enabled = true,
        char = "│",
        highlight = highlight,
        show_start = true,
        show_end = true,
      },
    }
    apply_ibl_highlights()
    require("ibl").refresh_all()

    vim.api.nvim_create_autocmd("ColorScheme", {
      callback = function()
        vim.schedule(function()
          apply_ibl_highlights()
          require("ibl").refresh_all()
        end)
      end,
    })
  end,
}
