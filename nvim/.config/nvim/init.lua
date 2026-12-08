----------------------------------------------------------------------------------------------------
-- Nico's neovim configuration for Linux and macOS
----------------------------------------------------------------------------------------------------
-- The following configuration files are part of the configuration too:
----------------------------------------------------------------------------------------------------

-- ~/.config/nvim/lua/plugins.lua - Plugin installation
require 'plugins'

-- ~/.config/nvim/lua/editor.lua - Editor settings
require 'editor'

-- ~/.config/nvim/lua/plugconfig.lua - Plugin configuration
require 'plugconfig'

-- ~/.config/nvim/lua/dap.lua - Python debugger
-- require 'dap'

-- ~/.config/nvim/lua/neovide.lua - Neovide specific configuration
if vim.g.neovide then require 'neovide' end

-- ~/.config/nvim/lua/keybindings.lua - Custom keybindings
require 'keybindings'

-- Syntax color configurations

-- ~/.config/nvim/lua/syntax/rosepine.lua
-- require 'syntax.rosepine'

-- ~/.config/nvim/lua/syntax/retrobox.lua
-- require 'syntax.retrobox'

-- ~/.config/nvim/lua/syntax/roselight.lua
-- require 'syntax.roselight'

-- ~/.config/nvim/lua/syntax/gruvboxlight.lua
-- require 'syntax.gruvboxlight'

-- ~/.config/nvim/lua/syntax/edge.lua
require 'syntax.edge'

-- ~/.config/nvim/lua/syntax/edgelight.lua
-- require 'syntax.edgelight'

-- ~/.config/nvim/lua/syntax/nightfox.lua
-- require 'syntax.nightfox'

-- --------------------- Markdown settings ----------------------

vim.api.nvim_create_autocmd("FileType", {
    pattern = "markdown",
    callback = function()
        -- Start treesitter for markdown files (some quirks with neovim 0.11)
        vim.treesitter.start()
        -- Force markdown code blocks to have a specific background color
        vim.api.nvim_set_hl(0, "RenderMarkdownCode", { bg = "#1c1c1c", force = true })
        vim.api.nvim_set_hl(0, "RenderMarkdownCodeInline", { bg = "#1c1c1c", force = true })
        -- Force markdown headers to use these colours
        -- backgrounds
        vim.api.nvim_set_hl(0, "RenderMarkdownH1Bg", { bg = "#1e1e1e", force = true, underline = true, sp = "#3b3b3b" })
        vim.api.nvim_set_hl(0, "RenderMarkdownH2Bg", { bg = "#1e1e1e", force = true, underline = true, sp = "#3b3b3b" })
        vim.api.nvim_set_hl(0, "RenderMarkdownH3Bg", { bg = "#1e1e1e", force = true, underline = true, sp = "#3b3b3b" })
        vim.api.nvim_set_hl(0, "RenderMarkdownH4Bg", { bg = "#1e1e1e", force = true, underline = true, sp = "#3b3b3b" })
        vim.api.nvim_set_hl(0, "RenderMarkdownH5Bg", { bg = "#1e1e1e", force = true, underline = true, sp = "#3b3b3b" })
        vim.api.nvim_set_hl(0, "RenderMarkdownH6Bg", { bg = "#1e1e1e", force = true, underline = true, sp = "#3b3b3b" })
        -- texts
        vim.api.nvim_set_hl(0, "@markup.heading.1.markdown", { fg = "#9ec67e", force = true, bold = true })
        vim.api.nvim_set_hl(0, "@markup.heading.2.markdown", { fg = "#6cb6eb", force = true, bold = true })
        vim.api.nvim_set_hl(0, "@markup.heading.3.markdown", { fg = "#ec7279", force = true, bold = true })
        vim.api.nvim_set_hl(0, "@markup.heading.4.markdown", { fg = "#deb974", force = true, bold = true })
        vim.api.nvim_set_hl(0, "@markup.heading.5.markdown", { fg = "#885a9b", force = true, bold = true })
        vim.api.nvim_set_hl(0, "@markup.heading.6.markdown", { fg = "#ad3861", force = true, bold = true })
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "cpp", "hpp", "c", "h" },
    callback = function()
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
        vim.opt_local.expandtab = true
    end
})

-- JSON indents with 2 spaces; everything else keeps the global 4 (lua/editor.lua)
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "json", "jsonc" },
    callback = function()
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.softtabstop = 2
        vim.opt_local.expandtab = true
    end
})

-- md2pdf

vim.api.nvim_create_user_command('Md2Pdf', function()
    -- Get the absolute path of the current buffer
    local input_file = vim.fn.expand('%:p')

    if input_file == '' then
        print('❌ Error: No file in the current buffer.')
        return
    end

    -- Get the filename without the extension
    local base_name = vim.fn.expand('%:t:r')

    -- Construct the output path, expanding ~ to the real home dir
    local output_file = vim.fn.expand('~/Downloads/' .. base_name .. '.pdf')

    -- Expand the md2pdf binary path too, so it's not hardcoded
    local md2pdf_bin = vim.fn.expand('~/bin/md2pdf')

    local cmd = string.format('!%s %s %s',
        vim.fn.shellescape(md2pdf_bin),
        vim.fn.shellescape(input_file),
        vim.fn.shellescape(output_file))

    print('🔄 Converting to PDF...')
    vim.cmd(cmd)
end, { desc = 'Convert current markdown file to PDF in ~/Downloads' })

-- Map <leader>pf to run the :Md2Pdf command
vim.keymap.set('n', '<leader>pf', ':Md2Pdf<CR>', { noremap = true, silent = true, desc = 'Convert MD to PDF' })

-- Modelfile syntax

vim.filetype.add({
    filename = {
        ['Modelfile'] = 'dockerfile',
    },
    pattern = {
        ['.*Modelfile.*'] = 'dockerfile',
    },
})
