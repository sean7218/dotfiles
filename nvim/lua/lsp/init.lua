require("lsp.fidget")
require("lsp.diagnostics")
require("lsp.onattach")
require("lsp.lspconfigs")
require("lsp.blinkcmp")


local builtin = require('fzf-lua')
vim.keymap.set('n', 'gd', builtin.lsp_definitions, { desc = '[G]oto [D]efinition' })
vim.keymap.set('n', 'gr', builtin.lsp_references, { desc = '[G]oto [R]eferences' })
vim.keymap.set('n', 'gri', builtin.lsp_implementations, { desc = '[G]oto [I]mplementation' })
vim.keymap.set('n', 'grd', builtin.lsp_typedefs, { desc = '[G]oto [T]ype Definition' })
vim.keymap.set('n', 'gO', builtin.lsp_document_symbols, { desc = 'Open Document Symbols' })
vim.keymap.set('n', 'gW', builtin.lsp_workspace_symbols, { desc = 'Open Workspace Symbols' })

--
-- vim.api.nvim_create_autocmd('LspAttach', {
--     group = vim.api.nvim_create_augroup('fzflua-lsp-attach', { clear = true }),
--     callback = function(event)
--         local buf = event.buf
--
--         -- Find references for the word under your cursor.
--         vim.keymap.set('n', 'grr', builtin.lsp_implementations, { buffer = buf, desc = '[G]oto [R]eferences' })
--
--         -- Jump to the implementation of the word under your cursor.
--         -- Useful when your language has ways of declaring types without an actual implementation.
--         vim.keymap.set('n', 'gri', builtin.lsp_implementations, { buffer = buf, desc = '[G]oto [I]mplementation' })
--
--         -- Jump to the definition of the word under your cursor.
--         -- This is where a variable was first declared, or where a function is defined, etc.
--         -- To jump back, press <C-t>.
--         vim.keymap.set('n', 'grd', builtin.lsp_type_definitions, { buffer = buf, desc = '[G]oto [D]efinition' })
--
--         -- Fuzzy find all the symbols in your current document.
--         -- Symbols are things like variables, functions, types, etc.
--         vim.keymap.set('n', 'gO', builtin.lsp_dynamic_workspace_symbols, { buffer = buf, desc = 'Open Document Symbols' })
--
--         -- Fuzzy find all the symbols in your current workspace.
--         -- Similar to document symbols, except searches over your entire project.
--         vim.keymap.set('n', 'gW', builtin.lsp_dynamic_workspace_symbols, { buffer = buf, desc = 'Open Workspace Symbols' })
--
--         -- Jump to the type of the word under your cursor.
--         -- Useful when you're not sure what type a variable is and you want to see
--         -- the definition of its *type*, not where it was *defined*.
--         vim.keymap.set('n', 'grt', builtin.lsp_type_definitions, { buffer = buf, desc = '[G]oto [T]ype Definition' })
--     end,
-- })

local servers = {
}

vim.pack.add {
    'https://github.com/neovim/nvim-lspconfig',
    'https://github.com/mason-org/mason.nvim',
    'https://github.com/mason-org/mason-lspconfig.nvim',
    'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim',
}

-- Automatically install LSPs and related tools to stdpath for Neovim
require('mason').setup {}

-- Ensure the servers and tools above are installed
--
-- To check the current status of installed tools and/or manually install
-- other tools, you can run
--    :Mason
--
-- You can press `g?` for help in this menu.
local ensure_installed = vim.tbl_keys(servers or {})
vim.list_extend(ensure_installed, {
    -- You can add other tools here that you want Mason to install
})

require('mason-tool-installer').setup { ensure_installed = ensure_installed }

for name, server in pairs(servers) do
    vim.lsp.config(name, server)
    vim.lsp.enable(name)
end
