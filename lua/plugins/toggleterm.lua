return {
  "akinsho/toggleterm.nvim",
  version = "*",
  cmd = { "ToggleTerm" },
  keys = {
    { "<leader>tt", "<cmd>ToggleTerm<cr>", desc = "Toggle terminal" },
  },
  config = function()
    local ok, toggleterm = pcall(require, "toggleterm")
    if not ok then
      vim.notify("toggleterm.nvim not installed", vim.log.levels.WARN)
      return
    end

    toggleterm.setup {
      size = 100,
      open_mapping = [[<c-\>]],
      hide_numbers = true,
      shade_filetypes = {},
      shade_terminals = false,
      shading_factor = 2,
      start_in_insert = true,
      persist_size = true,
      direction = "float",
      float_opts = {
        width = vim.o.columns,
        height = vim.o.lines,
        winblend = 30,
        highlights = {
          Normal = { guibg = "NONE" },
        },
      },
      close_on_exit = true,
      shell = vim.o.shell,
    }

    vim.keymap.set("n", "<leader>tt", "<cmd>ToggleTerm<cr>", {
      noremap = true,
      silent = true,
      desc = "Toggle terminal",
    })

    local Terminal = require("toggleterm.terminal").Terminal
    local lazygit = Terminal:new({
      cmd = "lazygit",
      hidden = true,
      direction = "vertical",
      close_on_exit = true,
    })
    function _lazygit_toggle()
      lazygit:toggle()
    end
    vim.keymap.set("n", "<leader>tg", _lazygit_toggle, { desc = "Toggle LazyGit" })
  end,
}
