-- Configuración de Mason (gestor de LSP, formatters, linters)
local status, mason = pcall(require, "mason")
if not status then
  return
end

mason.setup({
  ui = {
    icons = {
      package_installed = "✓",
      package_pending = "➜",
      package_uninstalled = "✗"
    }
  }
})
