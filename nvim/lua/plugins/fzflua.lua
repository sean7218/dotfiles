
vim.pack.add { 'https://github.com/ibhagwan/fzf-lua' }
vim.pack.add { 'https://github.com/nvim-tree/nvim-web-devicons' }

local fzflua = require("fzf-lua")

fzflua.setup {
    winopts = { 
        height  = 0.95,
        width   = 0.95,
    },
}

vim.keymap.set("n", "<leader>sf", fzflua.files, { silent = true, desc = "[F]zf [F]iles" })
vim.keymap.set("n", "<leader>sg", fzflua.live_grep_glob, { silent = true, desc = "[F]zf [G]rep" })
vim.keymap.set("n", "<leader>sj", fzflua.jumps, { silent = true, desc = "[F]zf [J]umps" })
vim.keymap.set("n", "<leader>sm", fzflua.marks, { silent = true, desc = "[F]zf [M]arks" })
vim.keymap.set("n", "<leader>sc", fzflua.quickfix, { silent = true, desc = "[F]zf [Q]uickfix" })
vim.keymap.set("n", "<leader>sr", fzflua.resume, { silent = true, desc = "[F]zf [R]esume" })
vim.keymap.set("n", "<leader><leader>", fzflua.buffers, { silent = true, desc = "[F]zf [B]uffers" })
