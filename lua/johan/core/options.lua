-- Opciones generales de Neovim
local opt = vim.opt

-- Números de línea
opt.relativenumber = true
opt.number = true

-- Tabs & indentación
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true

-- Envoltura de líneas
opt.wrap = false

-- Configuración de búsqueda
opt.ignorecase = true
opt.smartcase = true

-- Cursor line
opt.cursorline = true

-- Apariencia
opt.termguicolors = true
opt.background = "dark"
opt.signcolumn = "yes"

-- Backspace
opt.backspace = "indent,eol,start"

-- Clipboard
opt.clipboard:append("unnamedplus")

-- Ventanas divididas
opt.splitright = true
opt.splitbelow = true

-- Considerar - como parte de una palabra
opt.iskeyword:append("-")

-- Deshabilitar swapfile
opt.swapfile = false

-- Mejorar respuesta de teclado (evitar delays con escape)
opt.timeoutlen = 500 -- tiempo de espera para secuencias de teclas (ms)
opt.ttimeoutlen = 10 -- tiempo de espera para códigos de teclas (ms) - hace escape instantáneo
opt.updatetime = 250 -- tiempo para escribir swap y activar CursorHold

