return {
  "scottmckendry/cyberdream.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    local function apply_background()
      vim.api.nvim_set_hl(0, "Normal", { fg = "#ffffff", bg = "NONE" })
      vim.api.nvim_set_hl(0, "NormalNC", { fg = "#ffffff", bg = "NONE" })
      vim.api.nvim_set_hl(0, "NormalFloat", { fg = "#ffffff", bg = "NONE" })
      vim.api.nvim_set_hl(0, "SignColumn", { bg = "NONE" })
      vim.api.nvim_set_hl(0, "EndOfBuffer", { fg = "#081817", bg = "NONE" })
      vim.api.nvim_set_hl(0, "LineNr", { fg = "#6f8482", bg = "NONE" })
      vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#ffffff", bg = "NONE" })
      vim.api.nvim_set_hl(0, "FoldColumn", { fg = "#6f8482", bg = "NONE" })
      vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#16302f", bg = "NONE" })
      vim.api.nvim_set_hl(0, "StatusLine", { bg = "NONE" })
      vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "NONE" })
      vim.api.nvim_set_hl(0, "TabLine", { bg = "NONE" })
      vim.api.nvim_set_hl(0, "TabLineFill", { bg = "NONE" })
      vim.api.nvim_set_hl(0, "CursorLine", { bg = "#16302f" })
    end

    require("cyberdream").setup({
      variant = "default",
      transparent = true,
      colors = {
        bg = "#081817",
        bg_alt = "#0d2423",
        bg_highlight = "#16302f",
      },
    })

    local ok = pcall(vim.cmd, "colorscheme cyberdream")
    if not ok then
      vim.notify("Failed to load colorscheme 'cyberdream'", vim.log.levels.WARN)
    end
    apply_background()

    vim.api.nvim_create_autocmd("VimEnter", {
      once = true,
      callback = function()
        pcall(vim.cmd, "colorscheme cyberdream")
        apply_background()
      end,
    })
  end,
}
