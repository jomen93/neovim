-- Configuración de Mason Null-ls (none-ls)
local setup, mason_null_ls = pcall(require, "mason-null-ls")
if not setup then
  return
end

mason_null_ls.setup({
  ensure_installed = {
    "black",
    "prettier",
    "stylua",
  },
  automatic_installation = false,
  automatic_setup = true,
})
