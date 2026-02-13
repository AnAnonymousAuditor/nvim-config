---@module "lazy"
---@type LazySpec
return {
    "mbbill/undotree",
    init = function()
        vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle, { desc = "Open undotree" })
    end,
}
