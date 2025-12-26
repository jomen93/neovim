-- Configuración específica de Python para desarrollo
local opt = vim.opt

-- Configuración de Python específica para archivos .py
vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  callback = function()
    -- Indentación para Python (PEP 8)
    opt.tabstop = 4
    opt.shiftwidth = 4
    opt.softtabstop = 4
    opt.expandtab = true
    
    -- Línea máxima de 88 caracteres (Black formatter)
    opt.colorcolumn = "88"
    
    -- Mostrar espacios en blanco
    opt.list = true
    opt.listchars = { tab = '→ ', trail = '·', nbsp = '␣' }
  end,
})

-- Configuración para Dockerfiles
vim.api.nvim_create_autocmd("FileType", {
  pattern = "dockerfile",
  callback = function()
    opt.tabstop = 4
    opt.shiftwidth = 4
    opt.expandtab = true
  end,
})

-- Configuración para archivos Bash
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "sh", "bash", "zsh" },
  callback = function()
    opt.tabstop = 2
    opt.shiftwidth = 2
    opt.expandtab = true
  end,
})

-- Configuración para YAML (docker-compose, etc.)
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "yaml", "yml" },
  callback = function()
    opt.tabstop = 2
    opt.shiftwidth = 2
    opt.expandtab = true
  end,
})

-- Keymaps específicos para Python
vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  callback = function()
    local opts = { buffer = true, silent = true }
    
    -- Ejecutar archivo Python actual
    vim.keymap.set("n", "<leader>pr", ":!python3 %<CR>", opts)
    
    -- Ejecutar con debugging
    vim.keymap.set("n", "<leader>pd", ":lua require('dap-python').test_method()<CR>", opts)
    
    -- Organizar imports (si tienes isort instalado)
    vim.keymap.set("n", "<leader>pi", ":!isort %<CR>", opts)
    
    -- Formatear con black (si tienes black instalado)
    vim.keymap.set("n", "<leader>pf", ":!black %<CR>", opts)
  end,
})

-- Keymaps para Docker
vim.api.nvim_create_autocmd("FileType", {
  pattern = "dockerfile",
  callback = function()
    local opts = { buffer = true, silent = true }
    
    -- Build de imagen Docker
    vim.keymap.set("n", "<leader>db", ":!docker build -t my-image .<CR>", opts)
  end,
})
