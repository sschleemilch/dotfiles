vim.g.mapleader = ' '
vim.g.maplocalleader = ','

-- Indents
vim.o.shiftwidth = 4 -- size of an indent
vim.o.tabstop = 4 -- Number of spaces tabs count for
vim.o.smartindent = true -- Smartly indent newlines

vim.o.expandtab = true -- Expands tabs to spaces

vim.o.wrap = false -- Disables line wrapping

vim.o.ignorecase = true
vim.o.smartcase = true -- Not ignoring case if search contains capital letters

vim.o.undofile = true -- Stores undo history persistent
vim.o.writebackup = false -- Don't store backup while overwriting the file
vim.o.signcolumn = 'yes' -- Always show sign column
vim.o.updatetime = 300 -- Lower update time. Triggers CursorHold earlier
vim.o.winborder = 'single' -- floating border style
vim.o.scrolloff = 8 -- Keep more context when scrolling

vim.o.nu = true -- line numbers
vim.o.rnu = true -- relative line numbers

vim.o.foldlevelstart = 99 -- Do not fold initially
vim.wo.foldtext = '' -- Do not modify the line that is folded
vim.o.foldmethod = 'indent'

vim.opt.fillchars = {
    eob = ' ',
    fold = ' ',
}

vim.o.completeopt = 'menu,popup,menuone,noinsert,nosort'

function _G.FindFiles(cmdarg, _cmdcomplete)
    local fnames = vim.fn.systemlist('fd --hidden --type file --color never --follow')
    if #cmdarg == 0 then
        return fnames
    else
        return vim.fn.matchfuzzy(fnames, cmdarg)
    end
end

vim.o.findfunc = 'v:lua.FindFiles'

vim.o.grepprg = 'rg --vimgrep --hidden --smart-case'

-- Max completion menu entries
vim.o.pumheight = 15
vim.o.pumborder = 'single'

-- Diagnostics
local diagnostic_opts = {
    virtual_text = {
        current_line = true,
        prefix = '',
    },
}
Config.later(function()
    vim.diagnostic.config(diagnostic_opts)
end)

require('vim._core.ui2').enable()
