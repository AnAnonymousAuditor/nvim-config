---@module "lazy"
---@type LazySpec
return {
    "lewis6991/gitsigns.nvim",
    ---@module "gitsigns"
    ---@type Gitsigns.config
    opts = {
        signs = {
            add = { text = "+" },
            change = { text = "~" },
            delete = { text = "_" },
            topdelete = { text = "‾" },
            changedelete = { text = "~" },
        },
        attach_to_untracked = true,
    },
}
