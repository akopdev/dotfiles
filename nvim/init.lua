local core_modules = {
    -- Core Settings 
    "core/plugins",
    "core/autocmds",
    "core/keymaps",
    "core/options",
    "core/colorscheme",
    -- Plugin Configurations
    "plugins/autopairs",
    "plugins/cmp",
    "plugins/comment",
    "plugins/dashboard",
    "plugins/gitsigns",
    "plugins/indent_blackline",
    "plugins/lsp",
    "plugins/dap",
    "plugins/lualine",
    "plugins/barbar",
    "plugins/nvimtree",
    "plugins/telescope",
    "plugins/persisted",
    "plugins/pqf",
    "plugins/mkdnflow"
}

--- Using pcall we can handle better any loading issues
for _, module in ipairs(core_modules) do
  local ok, err = pcall(require, module)
  if not ok then
    vim.notify(("Failed to load %s:\n%s"):format(module, err), vim.log.levels.ERROR)
  end
end
