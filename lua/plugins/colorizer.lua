---@module "lazy"
---@type LazySpec
return {
    "catgoose/nvim-colorizer.lua",
    event = "BufReadPre",
    ---@module "colorizer"
    ---@type colorizer.SetupOptions
    opts = {
        options = {
            parsers = {
                css = true,
            },
        },
    },
}
