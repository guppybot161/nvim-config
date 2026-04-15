return {
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cmd = { "NvimTreeToggle", "NvimTreeFocus" },
    config = function()
      require("nvim-tree").setup({
        view = { width = 30 },
        renderer = {
          group_empty = true,
          icons = { show = { git = true, file = true, folder = true } },
        },
        filters = { dotfiles = false },
        git = { enable = true },
        actions = {
          open_file = { quit_on_open = false },
        },
      })
    end,
  },
}
