# 🐛 Guía Completa de Debugging en Neovim

## 🚀 Inicio Rápido (3 pasos)

1. **Abre tu archivo** (ej: `main.py`)
2. **Pon breakpoints** con `<leader>db` en las líneas donde quieras detener
3. **Presiona F5** y selecciona "FastAPI (uvicorn)"

¡Listo! El servidor arranca en modo debug.

---

## 🎮 Controles del Debugger

### Breakpoints
| Tecla | Acción |
|-------|--------|
| `<leader>db` | Toggle breakpoint (🔴) |
| `<leader>dc` | Breakpoint condicional (ej: `x > 10`) |

### Ejecución
| Tecla | Acción |
|-------|--------|
| `F5` | **Continuar** / Iniciar debug |
| `F10` | **Step Over** (siguiente línea) |
| `F11` | **Step Into** (entrar a función) |
| `F12` | **Step Out** (salir de función) |
| `<leader>dt` | **Terminar** debug |

### Interfaz
| Tecla | Acción |
|-------|--------|
| `<leader>du` | Toggle UI del debugger |

---

## 📋 Workflow Típico con FastAPI

### Ejemplo: Debuggear un POST endpoint

```python
# main.py
from fastapi import FastAPI

app = FastAPI()

@app.post("/users/")
def create_user(name: str, age: int):
    # 1. Pon breakpoint aquí con <leader>db
    user_data = {
        "name": name,
        "age": age
    }
    
    # 2. Y otro aquí si quieres
    if age < 18:
        user_data["minor"] = True
    
    return user_data
```

### Pasos:
1. **Abre `main.py`** en Neovim
2. **Pon breakpoint** (línea 8): `<leader>db`
3. **Inicia debug**: `F5` → Selecciona "FastAPI (uvicorn)"
4. **Servidor arranca** en `http://localhost:8000`
5. **Desde otra terminal** haz el POST:
   ```bash
   curl -X POST "http://localhost:8000/users/?name=Johan&age=25"
   ```
6. **¡Se detiene en el breakpoint!** 🎯

### ¿Qué puedes hacer ahora?

- **Ver variables**: Mira `name` y `age` en la ventana "Scopes"
- **Ejecutar código**: En la ventana "REPL" escribe `print(name)`
- **Siguiente línea**: Presiona `F10`
- **Entrar a función**: `F11`
- **Continuar**: `F5`

---

## 🔍 Entendiendo la UI

Cuando presionas `F5`, se abre automáticamente:

```
┌────────────────────────────────────────┐
│ 1. SCOPES (Variables locales)         │
│    → name = "Johan"                    │
│    → age = 25                          │
│    → user_data = {...}                 │
├────────────────────────────────────────┤
│ 2. BREAKPOINTS (Lista de breakpoints) │
│    → main.py:8                         │
├────────────────────────────────────────┤
│ 3. STACKS (Call stack)                │
│    → create_user()                     │
├────────────────────────────────────────┤
│ 4. WATCHES (Variables que sigues)     │
│    → Agrega: user_data["name"]        │
├────────────────────────────────────────┤
│ 5. REPL (Ejecuta código Python)       │
│    > print(f"Hola {name}")            │
└────────────────────────────────────────┘
```

---

## 💡 Trucos Útiles

### Breakpoint Condicional
```
<leader>dc → age > 18
```
Solo se detiene si `age > 18`

### Ver valor de variable rápido
Cuando está pausado en un breakpoint:
1. Mueve el cursor sobre la variable
2. Presiona `K` (hover)

### REPL Interactivo
En la ventana REPL puedes:
```python
# Ver cualquier variable
name

# Ejecutar código
len(user_data)

# Modificar variables (¡sí, en vivo!)
age = 99
```

### Múltiples Breakpoints
Puedes poner **todos los breakpoints que quieras**:
- En diferentes funciones
- En diferentes archivos
- Con condiciones distintas

El debugger se detendrá en cada uno.

---

## 🔧 Configuraciones Disponibles

Cuando presionas `F5`, tienes estas opciones:

1. **FastAPI (uvicorn)** - Usa el archivo actual
2. **FastAPI (puerto 8001)** - Usa `main.py` en puerto 8001
3. **Python: Current File** - Ejecuta el archivo actual
4. **Python: Module** - Ejecuta un módulo de Python

---

## 🎓 Ejercicio Práctico

Prueba este código:

```python
# test_debug.py
from fastapi import FastAPI

app = FastAPI()

def process_order(items: list, discount: float):
    total = 0
    for item in items:  # <-- Breakpoint aquí
        total += item["price"]
    
    if discount > 0:  # <-- Breakpoint aquí también
        total = total * (1 - discount)
    
    return {"total": total}

@app.post("/order/")
def create_order(items: list, discount: float = 0):
    result = process_order(items, discount)  # <-- Y aquí
    return result
```

### Tu tarea:
1. Pon breakpoints en las 3 líneas marcadas
2. Inicia debug (`F5`)
3. Ejecuta:
   ```bash
   curl -X POST "http://localhost:8000/order/" \
     -H "Content-Type: application/json" \
     -d '{
       "items": [
         {"name": "Pizza", "price": 10},
         {"name": "Soda", "price": 2}
       ],
       "discount": 0.1
     }'
   ```
4. Usa `F10` para avanzar línea por línea
5. En REPL escribe `total` para ver el valor
6. Usa `F11` para entrar en `process_order()`

---

## ❓ Troubleshooting

### "Error: debugpy not found"
```bash
pip install debugpy
```

### El servidor no arranca
Verifica el nombre del archivo en la configuración:
```lua
-- En dap.lua, línea que dice '${file}:app'
-- Cambia 'app' si tu variable FastAPI se llama diferente
```

### Los breakpoints no se activan (⚪ en vez de 🔴)
- Asegúrate de iniciar debug con `F5`
- Los breakpoints solo funcionan DESPUÉS de presionar `F5`

### Quiero debuggear otro framework (Django, Flask, etc.)
Edita `/home/johan/.config/nvim/lua/johan/plugins/dap.lua` y agrega nueva configuración.

---

## 🎯 Resumen de Teclas Importantes

```
F5        → Iniciar/Continuar
F10       → Siguiente línea (Step Over)
F11       → Entrar a función (Step Into)
F12       → Salir de función (Step Out)

<leader>db → Toggle breakpoint
<leader>dc → Breakpoint condicional
<leader>dt → Terminar debug
<leader>du → Toggle UI

K          → Ver valor de variable
```

---

¡Ahora ya sabes debuggear como un pro! 🚀
