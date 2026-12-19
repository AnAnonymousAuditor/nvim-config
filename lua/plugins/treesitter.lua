---@module "lazy"
---@type LazySpec
return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    -- opts = {
    --     -- install_dir = vim.fn.stdpath("data") .. "/site",
    -- },
    config = function()
        local ts = require("nvim-treesitter")
        local group = vim.api.nvim_create_augroup("custom-treesitter", { clear = true })
        local parsers = {
            -- Core Neovim parsers
            "c",
            "lua",
            "markdown",
            "markdown_inline",
            "query",
            "vim",
            "vimdoc",
            -- Javascript + queries
            "javascript",
            "jsx",
            "ecma",
            -- HTML + queries
            "html",
            "html_tags",
            -- XML + DTD
            "xml",
            "dtd",
            -- Other parsers
            "asm",
            "bash",
            "css",
            "csv",
            "tsv",
            "comment",
            "desktop",
            "diff",
            "git_config",
            "git_rebase",
            "gitcommit",
            "hyprlang",
            "ini",
            "java",
            "json",
            "python",
            "r",
            "regex",
            "ron",
            "sql",
            "toml",
            "typst",
            "yaml",
            "zsh",
        }
        ts.install(parsers)

        local installed = ts.get_installed()
        local to_uninstall = {}
        for _, parser in ipairs(installed) do
            if not vim.list_contains(parsers, parser) then
                table.insert(to_uninstall, parser)
            end
        end
        ts.uninstall(to_uninstall)

        -- NOTE: snippet taken from https://mhpark.me/posts/update-treesitter-main/
        local patterns = {}
        for _, parser in ipairs(parsers) do
            local parser_patterns = vim.treesitter.language.get_filetypes(parser)
            for _, pp in ipairs(parser_patterns) do
                table.insert(patterns, pp)
            end
        end

        vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
        vim.wo[0][0].foldmethod = "expr"
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        -- NOTE: Snippet yoinked from https://github.com/tjdevries/config.nvim/blob/7cad8009177b4c10083b21cfa14f8eebe308745e/lua/custom/treesitter.lua
        -- local syntax_on = {}
        vim.api.nvim_create_autocmd("FileType", {
            group = group,
            pattern = patterns,
            callback = function(args)
                local bufnr = args.buf
                local ok, parser = pcall(vim.treesitter.get_parser, bufnr)
                if not ok or not parser then
                    return
                end
                pcall(vim.treesitter.start)
            end,
        })
    end,
}
