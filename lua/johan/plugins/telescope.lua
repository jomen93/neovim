-- Configuración de Telescope
local telescope_setup, telescope = pcall(require, "telescope")
if not telescope_setup then
  return
end

local actions_setup, actions = pcall(require, "telescope.actions")
if not actions_setup then
  return
end

telescope.setup({
  defaults = {
    mappings = {
      i = {
        ["<C-k>"] = actions.move_selection_previous, -- mover a resultado anterior
        ["<C-j>"] = actions.move_selection_next, -- mover a siguiente resultado
        ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist, -- enviar seleccionados a quickfixlist
      },
    },
  },
})

telescope.load_extension("fzf")
