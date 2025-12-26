-- Configuración de nvim-tree
local setup, nvimtree = pcall(require, "nvim-tree")
if not setup then
  return
end

-- configuración recomendada de la documentación de nvim-tree
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

nvimtree.setup({
  renderer = {
    icons = {
      glyphs = {
        folder = {
          arrow_closed = "→",
          arrow_open = "↓",
        },
      },
    },
  },
  actions = {
    open_file = {
      window_picker = {
        enable = false,
      },
    },
  },
  git = {
    ignore = false,
  },
})

-- Abrir nvim-tree automáticamente al iniciar
local function open_nvim_tree()
  require("nvim-tree.api").tree.open()
end

vim.api.nvim_create_autocmd({ "VimEnter" }, { callback = open_nvim_tree })
