---@module "lazy"
---@type LazySpec
return {
    "iamcco/markdown-preview.nvim",
    enabled = false,
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    build = "cd app && npm install && git restore .",
    init = function ()
        vim.g.mkdp_filetypes = { "markdown" }
    end,
    ft = { "markdown" },
}
