-- Configuración básica de GitHub Copilot
-- No requiere configuración adicional, solo asegúrate de estar autenticado
-- Usa :Copilot setup para configurar por primera vez

-- Configurar Tab para aceptar sugerencias de Copilot
vim.g.copilot_no_tab_map = false  -- Permitir Tab
vim.g.copilot_assume_mapped = false

-- Configuración de teclas adicionales
vim.api.nvim_set_keymap("i", "<C-J>", 'copilot#Accept("<CR>")', { silent = true, expr = true })
vim.api.nvim_set_keymap("i", "<C-]>", 'copilot#Next()', { silent = true, expr = true })
vim.api.nvim_set_keymap("i", "<C-[>", 'copilot#Previous()', { silent = true, expr = true })

