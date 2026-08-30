vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = args.buf, desc = desc })
    end
    map("n", "grd", vim.lsp.buf.definition, "LSP: Go to definition")
    map("n", "grr", vim.lsp.buf.references, "LSP: References")
    map("n", "K", vim.lsp.buf.hover, "LSP: Hover")
    map("n", "grn", vim.lsp.buf.rename, "LSP: Rename")
    map("n", "gra", vim.lsp.buf.code_action, "LSP: Code action")
  end,
})

vim.lsp.config("pyright", {
  root_markers = {
    "pyproject.toml",
    "setup.py",
    "setup.cfg",
    "requirements.txt",
    ".git",
  },
  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "workspace",
      },
    },
  },
})

vim.lsp.config("clangd", {
  root_markers = {
    "compile_commands.json",
    "compile_flags.txt",
    ".clangd",
    ".git",
  },
  cmd = { "clangd", "--background-index", "--clang-tidy" },
})

vim.lsp.config("rust_analyzer", {
  root_markers = { "Cargo.toml", "rust-project.json", ".git" },
  settings = {
    ["rust-analyzer"] = {
      cargo = { allFeatures = true },
    },
  },
})

vim.lsp.config("lua_ls", {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
  root_markers = { ".luarc.json", ".luarc.jsonc", "stylua.toml", ".git" },
  settings = {
    Lua = {
      diagnostics = { globals = { "vim" } },
      workspace = {
        library = vim.api.nvim_get_runtime_file("", true),
        checkThirdParty = false ,
      },
      runtime = { version = "LuaJIT" },
    },
  },
})

vim.lsp.config("tinymist", {
  root_markers = {
    "main.typ",
    ".git",
  },
  cmd = { "tinymist", "lsp" },
})


vim.lsp.enable({
  -- "clangd",
  "pyright",
  -- "rust_analyzer",
  "lua_ls",
  "tinymist",
})
