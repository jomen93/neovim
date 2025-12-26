-- Configuración de Copilot Status
local status, copilot_status = pcall(require, "copilot-status")
if not status then
  return
end

copilot_status.setup({
  icons = {
    idle = " ",
    error = " ",
    offline = " ",
    warning = "𥉉 ",
    loading = " ",
  },
  debug = false,
})
