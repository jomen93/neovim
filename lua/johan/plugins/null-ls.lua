-- Configuración de none-ls (fork de null-ls) para formateo y linting
local setup, null_ls = pcall(require, "null-ls")
if not setup then
  return
end

local formatting = null_ls.builtins.formatting
local diagnostics = null_ls.builtins.diagnostics

-- Configurar null-ls (solo con herramientas básicas que siempre funcionan)
null_ls.setup({
  sources = {
    -- Python (solo Black por ahora)
    formatting.black,
    
    -- JavaScript/TypeScript
    formatting.prettier,
    
    -- Lua
    formatting.stylua,
  },
  
  -- Formatear automáticamente al guardar
  on_attach = function(client, bufnr)
    if client.supports_method("textDocument/formatting") then
      vim.api.nvim_create_autocmd("BufWritePre", {
        buffer = bufnr,
        callback = function()
          vim.lsp.buf.format({ bufnr = bufnr })
        end,
      })
    end
  end,
})
