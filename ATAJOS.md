# 🚀 Atajos de Neovim - Configuración Johan

## 📋 Navegación General
| Atajo | Acción |
|-------|--------|
| `Ctrl + w + h/l` | Moverse entre ventanas (izquierda/derecha) |
| `Ctrl + w + w` | Ciclar entre ventanas |
| `<leader>sv` | Split vertical |
| `<leader>sh` | Split horizontal |
| `<leader>sx` | Cerrar split actual |

## 🌲 Nvim-tree (Explorador de Archivos)
| Atajo | Acción |
|-------|--------|
| `<leader>e` | Toggle nvim-tree |
| `a` | Crear archivo/carpeta |
| `d` | Eliminar |
| `r` | Renombrar |
| `x` | Cortar |
| `c` | Copiar |
| `p` | Pegar |
| `R` | Refrescar |

## 🔭 Telescope (Búsqueda)
| Atajo | Acción |
|-------|--------|
| `Ctrl + f` | 🔍 Buscar en archivo actual (estilo VS Code) |
| `Ctrl + Shift + f` | 🔎 Buscar en todo el proyecto (estilo VS Code) |
| `<leader>ff` | Buscar archivos |
| `<leader>fs` | Buscar texto (grep) |
| `<leader>fc` | Buscar string bajo el cursor |
| `<leader>fb` | Buscar buffers |
| `<leader>fh` | Buscar ayuda |

## 🤖 Copilot Chat (Agente IA)
| Atajo | Acción |
|-------|--------|
| `<leader>aa` | Toggle Copilot Chat |
| `<leader>ae` | Explicar código |
| `<leader>at` | Generar tests |
| `<leader>af` | Arreglar código |
| `<leader>ad` | Generar documentación |
| `<leader>ao` | Optimizar código |
| `<leader>ar` | Revisar código |

### 🎯 Dar Contexto al Agente
```
En el chat de Copilot usa estos símbolos:

#file:nombre_archivo.py     → Incluir archivo específico
#buffer                      → Incluir archivo actual
@workspace                   → Usar todo el workspace
```

**Ejemplo de uso:**
```
#file:models.py #file:schemas.py 
Como puedo reparar esta función, pero utiliza 
las definiciones de estos archivos
```

## 🐛 Debugging (nvim-dap)

### Atajos Principales
| Atajo | Acción |
|-------|--------|
| `<leader>db` | Toggle breakpoint (🔴) |
| `<leader>dB` | Breakpoint condicional (ej: `age < 18`) |
| `F5` o `<leader>dc` | **Iniciar/Continuar debug** |
| `F10` o `<leader>do` | Step over (siguiente línea) |
| `F11` o `<leader>di` | Step into (entrar a función) |
| `F12` o `<leader>dO` | Step out (salir de función) |
| `<leader>dr` | Toggle REPL (consola interactiva) |
| `<leader>du` | Toggle UI (mostrar/ocultar ventanas) |
| `<leader>dt` | Terminar debug |
| `<leader>dl` | Ejecutar último debug |
| `K` | Ver valor de variable (hover) |

### 🚀 FastAPI Debugging - Tutorial Completo

#### Setup Inicial (solo una vez)
```bash
# Ya instalado ✓ debugpy
# Ya instalado ✓ fastapi
# Ya instalado ✓ uvicorn
```

#### Workflow Básico (4 PASOS)
1. **Abre tu archivo FastAPI** en Neovim
   ```bash
   nvim /tmp/test_debug_simple.py
   ```

2. **Pon breakpoints** con `<leader>db` 
   - Mueve cursor a línea donde quieres pausar
   - Presiona: `Espacio` + `d` + `b`
   - Aparece un 🔴 rojo en el margen

3. **Inicia debug**: Presiona `F5`
   - Se abre selector de configuraciones
   - Selecciona: **"FastAPI (uvicorn)"**
   - Servidor arranca en modo debug (puerto 8000)
   - Se abre UI del debugger automáticamente

4. **Haz request** desde otra terminal
   ```bash
   curl http://localhost:8000/
   ```
   ¡Se detiene en el breakpoint! 🎯

#### Controles Durante Debug
```
F5          → Continuar hasta siguiente breakpoint
F10         → Ejecutar línea actual (Step Over)
F11         → Entrar a función (Step Into)  
F12         → Salir de función (Step Out)
<leader>dt  → Detener debug completamente
<leader>du  → Mostrar/ocultar ventanas
```

#### Ejemplo Práctico
```python
# test.py
from fastapi import FastAPI
app = FastAPI()

@app.post("/users/")
def create_user(name: str, age: int):
    # <leader>db aquí para poner breakpoint 🔴
    user = {"name": name, "age": age}
    
    # <leader>db aquí también si quieres 🔴
    if age < 18:
        user["minor"] = True
    
    return user
```

**Ejecuta debug:**
1. Abre: `nvim test.py`
2. Pon breakpoint: `<leader>db` en línea 7
3. Inicia: `F5` → Selecciona "FastAPI (uvicorn)"
4. Request:
   ```bash
   curl -X POST "http://localhost:8000/users/?name=Ana&age=16"
   ```
5. ¡Se pausa en tu breakpoint!
6. Inspecciona variables en ventana "Scopes"
7. Avanza: `F10`

#### 🔍 Ventanas del Debugger
Cuando activas debug (`<leader>du`), se abren:
- **Scopes**: Variables locales (name, age, user, etc.)
- **Breakpoints**: Lista de todos tus breakpoints
- **Stacks**: Call stack (qué función llamó a cuál)
- **Watches**: Variables que quieres seguir
- **REPL**: Consola Python interactiva

#### 💡 Trucos Útiles

**Ver valor de variable:**
- Mueve cursor sobre variable
- Presiona `K` (hover)

**Ejecutar código en REPL:**
```python
# En la ventana REPL puedes escribir:
print(name)
age * 2
user["name"].upper()
```

**Breakpoint Condicional:**
- En vez de `<leader>db`, pon cursor en línea
- Escribe: `:lua require'dap'.set_breakpoint(vim.fn.input('Condition: '))`
- Ejemplo: `age < 18` (solo se detiene si age es menor a 18)

**Múltiples Breakpoints:**
- Pon todos los que quieras
- El debugger se detendrá en cada uno

#### 📋 Archivo de Prueba
Creé un archivo de ejemplo en `/tmp/test_fastapi_debug.py`
Ábrelo y prueba los ejercicios que incluye.

#### ❓ Troubleshooting
- **"debugpy not found"**: `pip install debugpy`
- **Breakpoints no se activan**: Inicia debug primero con `<leader>dc`
- **Puerto ocupado**: Cambia puerto en configuración DAP

## 💡 LSP (Lenguaje)
| Atajo | Acción |
|-------|--------|
| `gd` | Ir a definición |
| `gD` | Ir a declaración |
| `gi` | Ir a implementación |
| `gr` | Ver referencias |
| `K` | Hover (mostrar info) |
| `<leader>ca` | Code actions |
| `<leader>rn` | Renombrar símbolo |
| `[d` | Diagnóstico anterior |
| `]d` | Siguiente diagnóstico |

## 📝 Comentarios
| Atajo | Acción |
|-------|--------|
| `gcc` | Comentar/descomentar línea |
| `gc` (visual) | Comentar selección |

## 💻 Terminal (Integrada en Neovim)
| Atajo | Acción |
|-------|--------|
| `<leader>tt` | Abrir terminal horizontal |
| `<leader>tv` | Abrir terminal vertical |
| `Ctrl + x` | Salir de modo terminal (volver a Normal) |
| `i` o `a` | Entrar a modo terminal (desde Normal) |
| `:q` | Cerrar terminal (desde modo Normal) |

### 🎯 Tips Terminal
- **Navegación**: Una vez en modo Normal (`Ctrl+x`), puedes usar movimientos vim normales
- **Copiar/pegar**: En modo Normal, `y` para copiar, `p` para pegar
- **Cambiar entre ventanas**: `Ctrl+w` + `h/j/k/l` para moverte entre terminal y código

## 🎨 Formato
El código se formatea automáticamente al guardar con:
- **Python**: Black
- **JavaScript/TypeScript**: Prettier
- **Lua**: Stylua

---

## 🔥 Tips de Uso con Copilot Agent

### Modo ASK (Sugerencias inline)
- Escribe comentarios con `#` en tu código
- Copilot sugiere código automáticamente
- `Tab` para aceptar sugerencia

### Modo AGENTE (CopilotChat)
1. Abre con `<leader>aa`
2. Dale contexto con `#file:` o `@workspace`
3. Escribe tu pregunta o instrucción
4. Usa atajos rápidos (`<leader>ae`, `<leader>at`, etc.)

**Ejemplo real:**
```
<leader>aa  (abrir chat)

#file:database.py #file:models.py @workspace
Crea un endpoint CRUD completo para el modelo User,
incluye validación de schemas y manejo de errores
```

## 🐍 Lenguajes Configurados
- ✅ Python (pyright + Black)
- ✅ JavaScript/TypeScript (ts_ls + Prettier)
- ✅ Bash (bashls)
- ✅ Docker (dockerls)
- ✅ YAML (yamlls)
- ✅ Lua (lua_ls + Stylua)
- ✅ HTML/CSS

---
**Nota**: `<leader>` está configurado como la tecla `espacio` por defecto
