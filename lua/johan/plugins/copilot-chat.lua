-- Configuración de CopilotChat
local status, copilot_chat = pcall(require, "CopilotChat")
if not status then
  return
end

copilot_chat.setup({
  debug = false,
  show_help = "yes",
  window = {
    layout = 'vertical', -- o 'float', 'horizontal'
    width = 0.4, -- 40% del ancho
    height = 0.6,
  },
  prompts = {
    Explain = "Explica cómo funciona este código.",
    Review = "Revisa el siguiente código y proporciona sugerencias de mejora.",
    Tests = "Genera pruebas unitarias para este código.",
    Refactor = "Refactoriza este código para mejorar su claridad y legibilidad.",
    FixCode = "Arregla los bugs en este código.",
    FixError = "Explica el error en el siguiente texto y proporciona una solución.",
    BetterNamings = "Proporciona mejores nombres para las variables y funciones en el siguiente código.",
    Documentation = "Escribe documentación para el siguiente código.",
    SwaggerApiDocs = "Escribe documentación de API siguiendo el estándar Swagger.",
    SwaggerJsDocs = "Escribe documentación JSDoc para el siguiente código de API.",
    Summarize = "Resume el siguiente texto.",
    Spelling = "Corrige errores de ortografía y gramática en el siguiente texto.",
    Wording = "Mejora la redacción del siguiente texto.",
    Concise = "Reescribe el siguiente texto para hacerlo más conciso.",
  },
})

-- ═══════════════════════════════════════════════════════════════
-- KEYMAPS PARA COPILOT CHAT
-- ═══════════════════════════════════════════════════════════════

local keymap = vim.keymap

-- Abrir Copilot Chat (modo NORMAL y VISUAL)
keymap.set({"n", "v"}, "<leader>aa", "<cmd>CopilotChatToggle<cr>", { desc = "Toggle Copilot Chat" })

-- Comandos rápidos en modo VISUAL (primero selecciona con V)
keymap.set("v", "<leader>ae", "<cmd>CopilotChatExplain<cr>", { desc = "Copilot: Explicar" })
keymap.set("v", "<leader>at", "<cmd>CopilotChatTests<cr>", { desc = "Copilot: Tests" })
keymap.set("v", "<leader>af", "<cmd>CopilotChatFix<cr>", { desc = "Copilot: Arreglar" })
keymap.set("v", "<leader>ad", "<cmd>CopilotChatDocs<cr>", { desc = "Copilot: Documentar" })
keymap.set("v", "<leader>ao", "<cmd>CopilotChatOptimize<cr>", { desc = "Copilot: Optimizar" })
keymap.set("v", "<leader>ar", "<cmd>CopilotChatReview<cr>", { desc = "Copilot: Revisar" })

-- Pregunta personalizada en modo NORMAL
keymap.set("n", "<leader>aq", function()
  local input = vim.fn.input("Pregunta a Copilot: ")
  if input ~= "" then
    require("CopilotChat").ask(input, { selection = require("CopilotChat.select").buffer })
  end
end, { desc = "Copilot: Pregunta" })

-- Limpiar chat
keymap.set("n", "<leader>ax", "<cmd>CopilotChatReset<cr>", { desc = "Copilot: Limpiar chat" })
