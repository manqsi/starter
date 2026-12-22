return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  event = { "BufReadPost", "BufNewFile" },
  opts = {
    highlight = { enable = true },
    indent = { enable = true },
    ensure_installed = {
      "lua",
      "vim",
      "go",
      "python",
      "cpp",
      "javascript",
      "typescript",
      "bash",
      "c",
      "asm",
      "nasm",
    },
},
}