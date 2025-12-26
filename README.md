# Configuración de Neovim

## ✅ Versión Instalada

**Neovim v0.12.0-dev** - Compatible con todos los plugins modernos

## 🚀 Instalación y Configuración

### Opción 1: Instalación Automática (Recomendada)

Ejecuta el script de instalación completa:

```bash
~/.config/nvim/install_all.sh
```

Este script:
- ✅ Verifica la versión de Neovim
- 🧹 Limpia instalaciones anteriores
- 📦 Instala dependencias del sistema (ripgrep, fd-find, etc.)
- 📝 Te da instrucciones claras de los próximos pasos

### Opción 2: Instalación Manual

#### Paso 1: Limpiar e instalar plugins

Ejecuta el script de reinstalación:

```bash
~/.config/nvim/reinstall.sh
```

#### Paso 2: Instalar plugins

Abre Neovim y ejecuta:

```vim
:PackerSync
```

Espera a que termine la instalación de todos los plugins. Puede que veas algunos errores la primera vez, es normal.

### Paso 3: Cerrar y reabrir Neovim

Cierra completamente Neovim y vuelve a abrirlo.

### Paso 4: Configurar GitHub Copilot (opcional)

Si quieres usar Copilot, ejecuta:

```vim
:Copilot setup
```

Sigue las instrucciones para autenticarte con tu cuenta de GitHub.

## ⌨️ Atajos de Teclado Principales

### General
- `<Space>` - Tecla líder (leader)
- `jk` - Salir del modo insert
- `<leader>nh` - Limpiar resaltado de búsqueda

### Explorador de Archivos (nvim-tree)
- `<leader>e` - Abrir/cerrar explorador de archivos

### Telescope (Búsqueda)
- `<leader>ff` - Buscar archivos
- `<leader>fs` - Buscar texto en archivos (grep)
- `<leader>fc` - Buscar palabra bajo el cursor
- `<leader>fb` - Listar buffers abiertos
- `<leader>fh` - Buscar en ayuda

### Git
- `<leader>gc` - Ver commits de git
- `<leader>gb` - Ver branches de git
- `<leader>gs` - Ver estado de git

### Ventanas
- `<leader>sv` - Dividir ventana verticalmente
- `<leader>sh` - Dividir ventana horizontalmente
- `<leader>se` - Hacer ventanas del mismo tamaño
- `<leader>sx` - Cerrar ventana actual
- `<leader>sm` - Maximizar/restaurar ventana

### Pestañas
- `<leader>to` - Abrir nueva pestaña
- `<leader>tx` - Cerrar pestaña
- `<leader>tn` - Siguiente pestaña
- `<leader>tp` - Pestaña anterior

### LSP (Language Server)
- `gf` - Mostrar definiciones y referencias
- `gD` - Ir a declaración
- `gd` - Ver definición
- `gi` - Ir a implementación
- `K` - Mostrar documentación
- `<leader>ca` - Acciones de código
- `<leader>rn` - Renombrar
- `<leader>D` - Mostrar diagnósticos de línea
- `[d` - Ir a diagnóstico anterior
- `]d` - Ir a siguiente diagnóstico
- `<leader>rs` - Reiniciar LSP

### Copilot Chat
- `<leader>cc` - Abrir/cerrar Copilot Chat
- `<leader>ce` - Explicar código (en modo visual)
- `<leader>cr` - Revisar código (en modo visual)
- `<leader>cf` - Arreglar código (en modo visual)
- `<leader>co` - Optimizar código (en modo visual)

### Debugging (DAP)
- `<leader>db` - Toggle breakpoint
- `<leader>dc` - Continuar/Iniciar debug
- `<leader>di` - Step into
- `<leader>do` - Step over
- `<leader>dO` - Step out
- `<leader>du` - Abrir/cerrar UI de debug
- `<leader>dt` - Terminar debug

## 🎨 Características

### ✅ Plugins Instalados

- **nvim-tree** - Explorador de archivos
- **Telescope** - Buscador fuzzy de archivos y texto
- **LSP** - Autocompletado inteligente y navegación de código
- **Treesitter** - Resaltado de sintaxis mejorado
- **GitHub Copilot** - Asistente de código con IA
- **CopilotChat** - Chat con Copilot para explicaciones y mejoras
- **nvim-dap** - Debugging para Python y JavaScript/TypeScript
- **Gitsigns** - Integración con Git
- **Comment.nvim** - Comentar código fácilmente con `gc`
- **autopairs** - Cierre automático de paréntesis y comillas
- **lualine** - Barra de estado mejorada

### 🎯 Servidores LSP Instalados

- Python (pyright)
- TypeScript/JavaScript (tsserver)
- HTML
- CSS
- Lua

## 🐛 Solución de Problemas

### Si ves errores al abrir Neovim:

1. Ejecuta el script de reinstalación
2. Abre Neovim y ejecuta `:PackerSync`
3. Cierra y vuelve a abrir Neovim

### Si Telescope no funciona:

Asegúrate de tener instalado `ripgrep`:

```bash
sudo apt install ripgrep  # Ubuntu/Debian
```

### Si Treesitter muestra errores:

Ejecuta en Neovim:

```vim
:TSUpdate
```

### Si necesitas actualizar plugins:

```vim
:PackerUpdate
:PackerCompile
```

## 📝 Notas

- La tecla líder es `<Space>` (barra espaciadora)
- Los archivos de configuración están organizados en:
  - `lua/johan/core/` - Configuraciones básicas
  - `lua/johan/plugins/` - Configuraciones de plugins
- Para ver todos los comandos de Copilot: `:Copilot`
- Para ver ayuda de cualquier plugin: `:help <nombre-plugin>`
