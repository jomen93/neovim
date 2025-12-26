# 🐍 Debugging con Entornos Virtuales en Neovim

## 🎯 Problema Resuelto

Ahora el debugger **detecta automáticamente** el entorno virtual activo en tu terminal.

## 📋 Cómo Funciona

### Orden de Detección (automático):

1. **VIRTUAL_ENV** (entorno activado en terminal) ← MÁS COMÚN
2. **venv** en el directorio actual (`./venv`)
3. **env** en el directorio actual (`./env`)
4. **.venv** en el directorio actual (`./.venv`)
5. **env_test** en el directorio actual (`./env_test`)
6. **python3 global** (fallback)

## 🚀 Workflow Correcto

### 1. Activa tu entorno virtual EN LA TERMINAL

```bash
cd ~/Documentos/itrio/test_proyect

# Activa tu entorno (ejemplo: env_test)
source env_test/bin/activate

# Verifica que está activo
which python
# Debe mostrar: /home/johan/Documentos/itrio/test_proyect/env_test/bin/python
```

### 2. Instala debugpy en ese entorno

```bash
# Asegúrate de que el entorno está activo (debe aparecer (env_test) en el prompt)
pip install debugpy fastapi uvicorn

# Verifica
python -c "import debugpy; print('✓ debugpy OK')"
```

### 3. Abre Neovim DESDE ESA TERMINAL

```bash
# IMPORTANTE: Desde la misma terminal donde activaste el venv
nvim test.py
```

### 4. Debuggea normalmente

Cuando abres Neovim, verás una notificación:
```
DAP usando Python: /home/johan/Documentos/itrio/test_proyect/env_test/bin/python
```

Esto confirma que está usando el Python correcto.

Luego:
1. Pon breakpoint: `<leader>db`
2. Inicia debug: `<leader>dc`
3. Selecciona: "FastAPI (uvicorn)"

## ✅ Verificación Rápida

Antes de debuggear, verifica en la terminal:

```bash
# 1. ¿Entorno activo?
echo $VIRTUAL_ENV
# Debe mostrar: /home/johan/Documentos/itrio/test_proyect/env_test

# 2. ¿Python correcto?
which python
# Debe mostrar path dentro del venv

# 3. ¿debugpy instalado?
python -c "import debugpy; print(debugpy.__version__)"
# Debe mostrar: 1.8.17 (o similar)

# 4. ¿FastAPI instalado?
python -c "import fastapi; print('✓ OK')"
```

## 🔧 Script de Setup Rápido

Creé un script que hace todo automáticamente:

```bash
chmod +x /tmp/install_debugpy_venv.sh
/tmp/install_debugpy_venv.sh
```

## 📝 Ejemplo Completo

```bash
# Terminal 1: Setup
cd ~/Documentos/itrio/test_proyect
source env_test/bin/activate
pip install debugpy fastapi uvicorn

# Crear archivo de prueba
cat > main.py << 'EOF'
from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def read_root():
    # Breakpoint aquí
    msg = "Hola desde venv"
    return {"message": msg}
EOF

# Abrir Neovim
nvim main.py

# En Neovim:
# 1. Ve a línea 8 (msg = ...)
# 2. Presiona: Espacio + d + b (aparece 🔴)
# 3. Presiona: Espacio + d + c (inicia debug)
# 4. Selecciona: "FastAPI (uvicorn)"

# Terminal 2: Test
curl http://localhost:8000/
# ¡Se detiene en el breakpoint!
```

## ⚠️ Troubleshooting

### El debugger no arranca

```bash
# Verifica que debugpy está en el venv activo
python -c "import debugpy"
# Si falla: pip install debugpy
```

### Usa Python global en vez del venv

```bash
# Asegúrate de activar el venv ANTES de abrir Neovim
source env_test/bin/activate
nvim main.py
```

### Notificación muestra Python incorrecto

```bash
# Verifica VIRTUAL_ENV
echo $VIRTUAL_ENV

# Si está vacío, activa el venv
source env_test/bin/activate
```

## 🎓 Tips Avanzados

### Cambiar de entorno sobre la marcha

Si cambias de entorno virtual:

1. Cierra Neovim
2. Activa el nuevo entorno
3. Abre Neovim de nuevo

### Múltiples proyectos

Cada proyecto puede tener su propio venv:

```bash
# Proyecto 1
cd ~/proyecto1
source venv/bin/activate
nvim app.py

# Proyecto 2
cd ~/proyecto2  
source env/bin/activate
nvim main.py
```

Cada uno usará su propio Python automáticamente.

### Verificar qué Python usa DAP

En Neovim, ejecuta:
```vim
:lua print(vim.inspect(require('dap').configurations.python[1].pythonPath))
```

Debe mostrar el path de tu venv.

## 📦 Alias Útil para .zshrc

Agrega esto a tu `~/.zshrc` para facilitar el setup:

```bash
# Activar venv y abrir nvim en un comando
vvim() {
    if [ -d "venv" ]; then
        source venv/bin/activate
    elif [ -d "env" ]; then
        source env/bin/activate
    elif [ -d ".venv" ]; then
        source .venv/bin/activate
    elif [ -d "env_test" ]; then
        source env_test/bin/activate
    else
        echo "⚠️  No se encontró entorno virtual"
        return 1
    fi
    
    # Instalar debugpy si no está
    python -c "import debugpy" 2>/dev/null || pip install debugpy
    
    nvim "$@"
}
```

Uso:
```bash
cd ~/proyecto
vvim main.py  # Activa venv automáticamente y abre nvim
```

---

## ✅ Resumen

1. **Activa venv** en terminal: `source env_test/bin/activate`
2. **Instala debugpy**: `pip install debugpy`
3. **Abre Neovim** desde esa terminal: `nvim archivo.py`
4. **Debuggea** como siempre: `<leader>db` → `<leader>dc`

¡El debugger usará automáticamente el Python del venv! 🎉
