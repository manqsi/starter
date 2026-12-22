return {
  "shellRaining/hlchunk.nvim",
  lazy = false,
  priority = 900,
  config = function()
    require("hlchunk").setup({
      chunk = {
        enable = false,
        use_treesitter = true,
        chars = {
          left_arrow = "─",
          horizontal_line = "─",
          vertical_line = "│",
          left_top = "╭",
          left_bottom = "╰",
          right_arrow = "─",
        },
        style = { { fg = "#00ffff" } },
      },
      line_num = {
        enable = false,
        use_treesitter = true,
        style = "FF6600FF",
      },
      indent = {
        enable = true,
        use_treesitter = false,
        chars = { "│" },
        style = {
          { fg = "#E06C75" },
          { fg = "#E5C07B" },
          { fg = "#61AFEF" },
          { fg = "#D19A66" },
          { fg = "#98C379" },
          { fg = "#C678DD" },
          { fg = "#56B6C2" },
        },
      },
    })
    vim.schedule(function()
      vim.cmd("redraw")
    end)
  end,
}