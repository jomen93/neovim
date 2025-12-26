-- Configuración de keymaps
vim.g.mapleader = " "

local keymap = vim.keymap

-- General keymaps
keymap.set("i", "jk", "<ESC>") -- salir de insert mode con jk
keymap.set("i", "<ESC>", "<ESC>", { noremap = true }) -- asegurar que ESC siempre funcione
keymap.set("n", "<leader>nh", ":nohl<CR>") -- limpiar búsqueda

keymap.set("n", "x", '"_x') -- eliminar carácter sin copiar al registro

-- Incrementar/decrementar números
keymap.set("n", "<leader>+", "<C-a>") -- incrementar
keymap.set("n", "<leader>-", "<C-x>") -- decrementar

-- Gestión de ventanas
keymap.set("n", "<leader>sv", "<C-w>v") -- dividir ventana verticalmente
keymap.set("n", "<leader>sh", "<C-w>s") -- dividir ventana horizontalmente
keymap.set("n", "<leader>se", "<C-w>=") -- hacer ventanas de igual ancho
keymap.set("n", "<leader>sx", ":close<CR>") -- cerrar ventana actual

keymap.set("n", "<leader>to", ":tabnew<CR>") -- abrir nueva pestaña
keymap.set("n", "<leader>tx", ":tabclose<CR>") -- cerrar pestaña actual
keymap.set("n", "<leader>tn", ":tabn<CR>") -- ir a siguiente pestaña
keymap.set("n", "<leader>tp", ":tabp<CR>") -- ir a pestaña anterior

-- Plugin keymaps

-- vim-maximizer
keymap.set("n", "<leader>sm", ":MaximizerToggle<CR>") -- maximizar/restaurar ventana

-- nvim-tree
keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>") -- toggle explorador de archivos

-- telescope
keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>") -- buscar archivos
keymap.set("n", "<leader>fs", "<cmd>Telescope live_grep<cr>") -- buscar texto en archivos
keymap.set("n", "<leader>fc", "<cmd>Telescope grep_string<cr>") -- buscar string bajo el cursor
keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<cr>") -- listar buffers abiertos
keymap.set("n", "<leader>fh", "<cmd>Telescope help_tags<cr>") -- buscar en ayuda

-- Búsqueda estilo VS Code
keymap.set("n", "<C-f>", "<cmd>Telescope current_buffer_fuzzy_find<cr>") -- Ctrl+f: buscar en archivo actual
keymap.set("n", "<C-S-f>", "<cmd>Telescope live_grep<cr>") -- Ctrl+Shift+f: buscar en todo el proyecto

-- telescope git commands
keymap.set("n", "<leader>gc", "<cmd>Telescope git_commits<cr>") -- listar commits
keymap.set("n", "<leader>gfc", "<cmd>Telescope git_bcommits<cr>") -- listar commits del buffer actual
keymap.set("n", "<leader>gb", "<cmd>Telescope git_branches<cr>") -- listar branches
keymap.set("n", "<leader>gs", "<cmd>Telescope git_status<cr>") -- listar cambios git

-- restart lsp server
keymap.set("n", "<leader>rs", ":LspRestart<CR>") -- reiniciar LSP

-- Copilot Chat
keymap.set("n", "<leader>cc", ":CopilotChatToggle<CR>") -- toggle Copilot Chat
keymap.set("v", "<leader>ce", ":CopilotChatExplain<CR>") -- explicar código seleccionado
keymap.set("v", "<leader>cr", ":CopilotChatReview<CR>") -- revisar código seleccionado
keymap.set("v", "<leader>cf", ":CopilotChatFix<CR>") -- arreglar código seleccionado
keymap.set("v", "<leader>co", ":CopilotChatOptimize<CR>") -- optimizar código seleccionado

-- Python específico (se cargan más en python-config.lua)
keymap.set("n", "<leader>pr", ":!python3 %<CR>") -- ejecutar archivo Python actual

-- Formateo
keymap.set("n", "<leader>fm", ":lua vim.lsp.buf.format()<CR>") -- formatear archivo actual

-- Terminal
keymap.set("n", "<leader>tt", ":split | terminal<CR>i") -- abrir terminal horizontal
keymap.set("n", "<leader>tv", ":vsplit | terminal<CR>i") -- abrir terminal vertical
keymap.set("t", "<C-x>", "<C-\\><C-n>") -- salir de terminal mode más fácil (Ctrl+x)

-- DAP (Debugging)
keymap.set("n", "<leader>db", "<cmd>lua require'dap'.toggle_breakpoint()<CR>") -- toggle breakpoint
keymap.set("n", "<leader>dB", function()
  local condition = vim.fn.input('Breakpoint condition: ')
  require('dap').set_breakpoint(condition)
end, { desc = "Breakpoint condicional" })
keymap.set("n", "<F5>", "<cmd>lua require'dap'.continue()<CR>") -- iniciar/continuar debug
keymap.set("n", "<F10>", "<cmd>lua require'dap'.step_over()<CR>") -- step over
keymap.set("n", "<F11>", "<cmd>lua require'dap'.step_into()<CR>") -- step into
keymap.set("n", "<F12>", "<cmd>lua require'dap'.step_out()<CR>") -- step out
keymap.set("n", "<leader>dc", "<cmd>lua require'dap'.continue()<CR>") -- continuar debug
keymap.set("n", "<leader>di", "<cmd>lua require'dap'.step_into()<CR>") -- step into
keymap.set("n", "<leader>do", "<cmd>lua require'dap'.step_over()<CR>") -- step over
keymap.set("n", "<leader>dO", "<cmd>lua require'dap'.step_out()<CR>") -- step out
keymap.set("n", "<leader>dr", "<cmd>lua require'dap'.repl.toggle()<CR>") -- toggle REPL
keymap.set("n", "<leader>dl", "<cmd>lua require'dap'.run_last()<CR>") -- ejecutar último
keymap.set("n", "<leader>du", "<cmd>lua require'dapui'.toggle()<CR>") -- toggle UI
keymap.set("n", "<leader>dt", "<cmd>lua require'dap'.terminate()<CR>") -- terminar debug
