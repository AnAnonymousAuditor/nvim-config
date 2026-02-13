---@module "lazy"
---@type LazySpec
return {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,
    ---@module "oil"
    ---@type oil.setupOpts
    opts = {
        view_options = {
            show_hidden = true,
        },
    },
    init = function()
        vim.keymap.set("n", "<leader>o", vim.cmd.Oil, { desc = "Oil" })
    end,
}
