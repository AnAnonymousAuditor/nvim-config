---@module "lazy"
---@type LazySpec
return {
    "kosayoda/nvim-lightbulb",
    version = false,
    ---@module "nvim-lightbulb"
    ---@type nvim-lightbulb.Config
    opts = {
        autocmd = {
            enabled = true,
        },
    },
}
