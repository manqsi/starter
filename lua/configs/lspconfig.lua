return {
  "neovim/nvim-lspconfig",
  config = function()
    local cmp_lsp = require "cmp_nvim_lsp"
    local uname = vim.uv.os_uname()
    local is_wsl = uname.sysname == "Linux"
      and (uname.release:lower():find("microsoft") ~= nil or vim.env.WSL_INTEROP ~= nil)
    local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
    local path_separator = vim.fn.has("win32") == 1 and ";" or ":"
    vim.env.PATH = mason_bin .. path_separator .. vim.env.PATH

    vim.diagnostic.config({
      signs = true,
      underline = true,
      virtual_text = true,
      update_in_insert = false,
      severity_sort = true,
    })

    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          diagnostics = {
            enable = true,
            globals = { "vim" },
          },
        },
      },
    })

    vim.lsp.config("*", {
      capabilities = cmp_lsp.default_capabilities(),
    })

    local clangd = vim.fn.exepath("clangd")
    local gxx = vim.fn.exepath("g++")
    local clangd_cmd

    if clangd ~= "" then
      clangd_cmd = { clangd, "--background-index" }
      if gxx ~= "" then
        table.insert(clangd_cmd, "--query-driver=" .. gxx)
      end
    elseif is_wsl then
      local mason_clangd = vim.fn.stdpath("data") .. "/mason/bin/clangd"
      if vim.fn.executable(mason_clangd) == 1 then
        clangd_cmd = { mason_clangd, "--background-index" }
      end
    else
      local mason_clangd = vim.fn.stdpath("data") .. "/mason/bin/clangd.cmd"
      if vim.fn.executable(mason_clangd) == 1 then
        clangd_cmd = { mason_clangd, "--background-index" }
      end
    end

    if clangd_cmd then
      vim.lsp.config("clangd", { cmd = clangd_cmd })
    end

    vim.lsp.enable("lua_ls")
    vim.lsp.enable("gopls")
    vim.lsp.enable("ts_ls")
    vim.lsp.enable("pyright")
    vim.lsp.enable("rust_analyzer")
    vim.lsp.enable("bashls")
    vim.lsp.enable("clangd")
    vim.lsp.enable("html")
    vim.lsp.enable("cssls")
    vim.lsp.enable("jsonls")
    vim.lsp.enable("yamlls")
  end
}