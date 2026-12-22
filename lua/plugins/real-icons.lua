return {
  "Mirsmog/real-icons.nvim",
  build = ":RealIcons install",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  opts = {
    backend = "disabled",
    fallback = {
      enabled = true,
      provider = "devicons",
    },
    integrations = {
      lualine = true,
      neo_tree = true,
      telescope = true,
    },
  },
}
