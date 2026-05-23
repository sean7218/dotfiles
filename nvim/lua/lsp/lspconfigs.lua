local capabilities = vim.lsp.protocol.make_client_capabilities()
local on_attach = function(client, bufnr)
    print("client is attached", bufnr, client)
end

vim.lsp.config["lls"] = {
    name = "lls",
    cmd = {
        "lua-language-server",
        "--loglevel=debug",
        "--logpath=~/.lsplogs/lua_ls",
        "--checklevel=Information",
    },
    filetypes = { 'lua' },
    root_markers = { '.luarc.json', '.luarc.jsonc' },
    root_dir = vim.fn.getcwd(),
    on_attach = on_attach,
    capabilities = capabilities,
    settings = {
        Lua = {
            runtime = {
                version = "LuaJIT",
            },
            diagnostics = {
                globals = { "hs", "vim" }
            },
            workspace = {
                library = {
                    vim.env.VIMRUNTIME,
                    vim.fn.stdpath('config') .. '/lua',
                }
            }
        }
    },
}
vim.lsp.enable('lls')

vim.lsp.config["sourcekit-lsp"] = {
    name = "sourcekit-lsp",
    cmd = {
        "sourcekit-lsp"
    },
    filetypes = { "swift" },
    root_markers = { 'Package.swift', 'buildServer.json', '.git' },
    root_dir = vim.fn.getcwd(),
    on_attach = function ()
        print("sourcekit-lsp attached")
    end,
    capabilities = capabilities
}

vim.lsp.enable("sourcekit-lsp")

vim.lsp.config["clangd"] = {
    name = "clangd",
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--header-insertion=iwyu",
        "--completion-style=detailed",
        "--function-arg-placeholders",
        "--fallback-style=llvm",
        "--log=error",
    },
    filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
    root_markers = {
        ".clangd",
        ".clang-tidy",
        "compile_commands.json",
        "compile_flags.txt",
        "CMakeLists.txt",
        ".git",
    },
    on_attach = on_attach,
    capabilities = capabilities,
}
vim.lsp.enable("clangd")
