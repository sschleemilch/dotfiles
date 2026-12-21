local gr = vim.api.nvim_create_augroup("custom-config", {})

local autocmd = function(event, pattern, callback, desc)
	local opts = { group = gr, pattern = pattern, callback = callback, desc = desc }
	vim.api.nvim_create_autocmd(event, opts)
end

-- Highlight on yank
autocmd("TextYankPost", nil, function()
	vim.hl.hl_op()
end, "Highlight on yank")

-- go to last loc when opening a buffer
autocmd("BufReadPost", nil, function(args)
	local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
	local line_count = vim.api.nvim_buf_line_count(args.buf)
	if mark[1] > 0 and mark[1] <= line_count then
		vim.cmd('normal! g`"zz')
	end
end, "Go to the last location when opening a buffer")

local patches = {
    NormalFloat = { link = 'Normal' },
    FloatBorder = { link = 'Comment' },
    FloatTitle = { bg = 'NONE', update = true },
    MiniFilesTitleFocused = { bg = 'NONE', update = true },
    MiniPickBorderText = { bg = 'NONE', update = true },
    MiniPickPrompt = { bg = 'NONE', update = true },
    MiniPickPromptPrefix = { bg = 'NONE', update = true },
    MiniPickPromptCaret = { bg = 'NONE', update = true },
    MiniClueTitle = { bg = 'NONE', update = true },
    Pmenu = { bg = 'NONE', update = true },
    PmenuExtra = { bg = 'NONE', update = true },
    PmenuKind = { bg = 'NONE', update = true },
    StatusLine = { bg = 'NONE', update = true },
    StatusLineNC = { bg = 'NONE', update = true },
    StatusLineTerm = { bg = 'NONE', update = true },
    StatusLineTermNC = { bg = 'NONE', update = true },
}

autocmd('ColorScheme', nil, function()
    for group, settings in pairs(patches) do
        vim.api.nvim_set_hl(0, group, settings)
    end
end, 'Highlights')
