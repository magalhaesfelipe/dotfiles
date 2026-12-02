return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  cmd = {
    "NvimTreeToggle",
    "NvimTreeFocus",
    "NvimTreeOpen",
    "NvimTreeFindFile",
    "NvimTreeCollapse",
  },
  opts = {
    hijack_netrw = false,
    view = {
      width = 30,
      side = "right",
    },
    filters = {
      dotfiles = false,
    },
  },
}
