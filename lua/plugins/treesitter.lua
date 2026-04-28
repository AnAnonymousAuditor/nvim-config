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
            "c",
            "lua",
            "markdown",
            "markdown_inline",
            "query",
            "vim",
            "vimdoc",
            "bash",
            "css",
            "comment",
            "html",
            "ini",
            "javascript",
            "java",
            "json",
            "latex",
            "python",
            "regex",
            "toml",
            "yaml",
        }
        ts.install(parsers)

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
        -- Snippet yoinked from https://github.com/tjdevries/config.nvim/blob/7cad8009177b4c10083b21cfa14f8eebe308745e/lua/custom/treesitter.lua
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
