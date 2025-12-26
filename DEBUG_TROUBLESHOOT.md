# 🐛 Debugging - Guía de Troubleshooting

## ❌ Problema: Servidor no arranca cuando presionas `<leader>dc`

### ✅ Verificado hasta ahora:
- ✓ Entorno virtual activo
- ✓ debugpy instalado en venv
- ✓ FastAPI y uvicorn instalados
- ✓ Servidor puede arrancar manualmente

### 🔍 Posibles causas:

#### 1. **Neovim no recargó la configuración**

**Solución:**
```bash
# Cierra Neovim completamente
# Asegúrate de que el venv está activo
cd ~/Documentos/itrio/test_proyect
source env_test/bin/activate

# Abre Neovim de nuevo
nvim test_debug.py
```

Cuando abras Neovim, deberías ver este mensaje:
```
DAP usando Python: /home/johan/Documentos/itrio/test_proyect/env_test/bin/python
```

Si NO ves ese mensaje, la configuración no se cargó.

#### 2. **Error silencioso en DAP**

Para ver los errores del debugger:

**En Neovim, ejecuta:**
```vim
:lua vim.g.dap_log_level = 'TRACE'
:lua require('dap').set_log_level('TRACE')
```

Luego intenta iniciar debug (`<leader>dc`) y mira los errores:
```vim
:messages
```

#### 3. **Revisar logs de DAP**

```vim
" En Neovim
:lua print(vim.fn.stdpath('cache') .. '/dap.log')
```

Esto te dirá dónde está el archivo de log. Luego puedes verlo:
```bash
cat ~/.cache/nvim/dap.log
```

### 🎯 Procedimiento de prueba paso a paso

```bash
# 1. Terminal - Preparación
cd ~/Documentos/itrio/test_proyect
source env_test/bin/activate
python -c "import debugpy; print('✓ debugpy OK')"

# 2. Abrir Neovim
nvim test_debug.py

# EN NEOVIM:
# 3. Verificar Python detectado
:lua print(os.getenv("VIRTUAL_ENV"))
# Debe mostrar: /home/johan/Documentos/itrio/test_proyect/env_test

# 4. Verificar configuración DAP
:lua print(vim.inspect(require('dap').configurations.python[1]))
# Debe mostrar la configuración de FastAPI con pythonPath correcto

# 5. Activar logs
:lua vim.g.dap_log_level = 'TRACE'

# 6. Ir a línea 11 (mensaje = ...)
:11

# 7. Poner breakpoint
Espacio + d + b
# Debe aparecer 🔴

# 8. Iniciar debug
Espacio + d + c
# Seleccionar: FastAPI (uvicorn)

# 9. Si falla, ver errores
:messages

# 10. Ver log completo
:lua print(vim.fn.stdpath('cache') .. '/dap.log')
```

### 🔧 Si sigue sin funcionar

Ejecuta esto EN NEOVIM para forzar reinicio de DAP:

```vim
:lua package.loaded['dap'] = nil
:lua package.loaded['dap-python'] = nil
:lua require('johan.plugins.dap')
:lua require('johan.plugins.dap.python')
:lua require('johan.plugins.dap.dapui')
```

### 📝 Alternativa: Arrancar servidor manualmente y solo debuggear

Si el debugger no puede arrancar uvicorn, puedes:

```bash
# Terminal 1: Arrancar servidor sin debug
cd ~/Documentos/itrio/test_proyect
source env_test/bin/activate
python -m debugpy --listen 0.0.0.0:5678 --wait-for-client -m uvicorn test_debug:app --reload --port 8000
```

Luego en Neovim:
```vim
" Conectar a servidor ya corriendo
:lua require('dap').continue()
```

### 🎯 Test definitivo

Prueba este comando directamente en la terminal:

```bash
cd ~/Documentos/itrio/test_proyect
source env_test/bin/activate

# Comando exacto que debería ejecutar DAP
python -m uvicorn test_debug:app --reload --host 0.0.0.0 --port 8000
```

Si esto funciona en terminal pero NO en DAP, el problema es la configuración de Neovim.

### 📋 Información a compartir si sigue fallando

1. Output de `:messages` en Neovim después de intentar debug
2. Contenido de `~/.cache/nvim/dap.log`
3. Output de `:lua print(vim.inspect(require('dap').configurations.python[1]))`
4. Output de `:lua print(os.getenv("VIRTUAL_ENV"))`

---

## 🚨 Workaround temporal

Mientras arreglamos el problema, puedes debuggear así:

```bash
# Terminal 1
cd ~/Documentos/itrio/test_proyect
source env_test/bin/activate
python -m debugpy --listen 5678 -m uvicorn test_debug:app --reload
```

```vim
" En Neovim - archivo: test_debug.py
" Pon breakpoints normales con <leader>db
" Luego conecta:
:lua require('dap').continue()
```

El debugger se conectará al servidor corriendo y los breakpoints funcionarán.
