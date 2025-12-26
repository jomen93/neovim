# 🎮 Guía Rápida: UI del Debugger en Neovim

## 🚀 Inicio Rápido

Cuando presionas `<leader>du` (Espacio + d + u), se abre la UI con 5 ventanas:

```
┌────────────────────────────────────────────────────────────┐
│                  TU CÓDIGO (ventana principal)             │
│   12 | def home():                                         │
│   13 |     mensaje = "Hola"  ← ▶️ (pausado aquí)          │
│   14 |     return {"mensaje": mensaje}                    │
├────────────────────────────────────────────────────────────┤
│ SCOPES         │ BREAKPOINTS │ STACKS    │ WATCHES │ REPL  │
│ mensaje="Hola" │ test.py:13  │ home()    │ (vacío) │ >>>   │
└────────────────────────────────────────────────────────────┘
```

---

## 🧭 Navegación entre Ventanas

### Moverse entre ventanas:
```
Ctrl + w + h  →  Ir a ventana izquierda
Ctrl + w + l  →  Ir a ventana derecha
Ctrl + w + j  →  Ir a ventana abajo
Ctrl + w + k  →  Ir a ventana arriba
Ctrl + w + w  →  Ciclar entre todas las ventanas
```

### Volver al código:
```
Ctrl + w + w  (varias veces hasta llegar)
o
Ctrl + w + l/h/j/k  (según donde esté)
```

---

## 📋 Las 5 Ventanas del Debugger

### 1️⃣ **SCOPES** (Variables Locales)

**Qué muestra:** Todas las variables en el scope actual

```
Variables
├─ mensaje = "Hola desde venv"
├─ resultado = "Hola Johan desde debugging"
└─ app = <FastAPI app>
```

**Cómo usar:**
- Navega con `j/k` (arriba/abajo)
- Presiona `Enter` sobre una variable para expandirla
- Si es un dict/list, muestra su contenido

**Ejemplo:**
```
user_data = {
  ├─ "name" = "Johan"
  ├─ "age" = 25
  └─ "email" = "test@test.com"
}
```

---

### 2️⃣ **BREAKPOINTS** (Lista de Breakpoints)

**Qué muestra:** Todos tus breakpoints activos

```
Breakpoints
├─ test_debug.py:13  ✓ (activo)
├─ test_debug.py:20  ✓ (activo)
└─ main.py:45        ✗ (desactivado)
```

**Cómo usar:**
- Navega con `j/k`
- Presiona `d` sobre un breakpoint para eliminarlo
- Presiona `Enter` para ir a esa línea en el código

---

### 3️⃣ **STACKS** (Call Stack)

**Qué muestra:** La pila de llamadas (qué función llamó a cuál)

```
Call Stack
├─ home() ← AQUÍ ESTÁS
├─ handle_request()
└─ app.route()
```

**Cómo usar:**
- Muestra cómo llegaste a donde estás pausado
- Útil para ver la secuencia de llamadas
- Navega con `j/k` y presiona `Enter` para ver ese frame

---

### 4️⃣ **WATCHES** (Variables a Observar)

**Qué muestra:** Variables que quieres seguir específicamente

**Cómo agregar un watch:**
1. Mueve cursor a ventana WATCHES: `Ctrl + w + w` hasta llegar
2. En modo normal, ejecuta: `:lua require('dapui').elements.watches.add()`
3. Escribe la expresión: `mensaje.upper()`
4. Ahora siempre verás el resultado

**Ejemplo:**
```
Watches
├─ mensaje = "Hola"
├─ len(mensaje) = 4
└─ mensaje.upper() = "HOLA"
```

---

### 5️⃣ **REPL** (Consola Interactiva)

**La MÁS ÚTIL** - Ejecuta código Python en vivo

**Cómo usar:**
1. Ve a ventana REPL: `Ctrl + w + w` hasta llegar
2. Entra en modo INSERT: `i`
3. Escribe código Python
4. Presiona `Enter`

**Ejemplos:**
```python
>>> mensaje
"Hola desde venv"

>>> mensaje.upper()
"HOLA DESDE VENV"

>>> len(mensaje)
16

>>> mensaje = "CAMBIADO"  # ¡Cambia la variable!
>>> mensaje
"CAMBIADO"

>>> import json
>>> json.dumps({"test": "ok"})
'{"test": "ok"}'
```

---

## 🎯 Workflow Típico

### 1. Iniciar Debug

```bash
# Terminal
cd ~/Documentos/itrio/test_proyect
source env_test/bin/activate
nvim test_debug.py
```

**En Neovim:**
```
:13              # Ir a línea 13
Espacio + d + b  # Poner breakpoint (🔴)
Espacio + d + c  # Iniciar debug
(seleccionar "FastAPI (uvicorn)")
Espacio + d + u  # Abrir UI
```

### 2. Cuando se Detiene en Breakpoint

**Opción A: Ver variables en SCOPES**
```
Ctrl + w + w  (hasta llegar a SCOPES)
j/k           (navegar por variables)
Enter         (expandir variable)
```

**Opción B: Usar REPL**
```
Ctrl + w + w  (hasta llegar a REPL)
i             (modo INSERT)
mensaje       (escribir y Enter)
```

**Opción C: Avanzar código**
```
Ctrl + w + w  (volver al código)
Espacio + d + o  (Step Over - siguiente línea)
Espacio + d + i  (Step Into - entrar a función)
```

### 3. Continuar o Detener

```
Espacio + d + c  # Continuar hasta siguiente breakpoint
Espacio + d + t  # Terminar debug
Espacio + d + u  # Cerrar UI
```

---

## 💡 Casos de Uso Reales

### Caso 1: Ver qué datos llegan en un POST

```python
@app.post("/users/")
def create_user(name: str, age: int):
    # Breakpoint aquí ↓
    user = {"name": name, "age": age}
    return user
```

**Cuando se detiene:**
1. Ve a SCOPES → verás `name` y `age`
2. O en REPL: `print(f"{name} tiene {age} años")`

### Caso 2: Debuggear lógica compleja

```python
def process_data(items: list):
    result = []
    for item in items:  # Breakpoint aquí
        if item > 10:
            result.append(item * 2)
    return result
```

**Cuando se detiene:**
- SCOPES: Ve `item` actual, `result` hasta ahora
- REPL: `len(result)` para ver cuántos llevas
- `Espacio + d + o` para avanzar al siguiente item del loop

### Caso 3: Modificar variables en vivo

```python
@app.get("/calc/")
def calculate(x: int, y: int):
    # Breakpoint aquí ↓
    result = x + y
    return {"result": result}
```

**En REPL:**
```python
>>> x
5
>>> y
3
>>> x = 100  # ¡Cambias el valor!
>>> # Ahora continúa (Espacio + d + c)
>>> # El resultado será 103 en vez de 8
```

---

## 🔥 Atajos Importantes Durante Debug

### En el código (ventana principal):
```
Espacio + d + b  →  Toggle breakpoint
Espacio + d + o  →  Step Over (siguiente línea)
Espacio + d + i  →  Step Into (entrar función)
Espacio + d + O  →  Step Out (salir función)
Espacio + d + c  →  Continue (hasta siguiente breakpoint)
Espacio + d + t  →  Terminar debug
Espacio + d + u  →  Toggle UI
K               →  Ver valor de variable (hover)
```

### En cualquier ventana:
```
Ctrl + w + w    →  Siguiente ventana
Ctrl + w + h/j/k/l  →  Ir a ventana (izq/abajo/arriba/der)
q               →  Cerrar ventana actual (en algunas)
```

---

## 📝 Ejemplo Completo Paso a Paso

```bash
# 1. Terminal
cd ~/Documentos/itrio/test_proyect
source env_test/bin/activate
nvim test_debug.py

# 2. En Neovim
:13                    # Ir a línea 13
Espacio + d + b        # Breakpoint
Espacio + d + c        # Iniciar
Espacio + d + u        # Abrir UI

# 3. En otra terminal
curl http://localhost:8000/

# 4. Cuando se detiene
Ctrl + w + w           # Ir a REPL
i                      # Modo INSERT
mensaje                # Ver variable
Ctrl + c               # Salir de INSERT
Espacio + d + o        # Avanzar línea
Espacio + d + c        # Continuar
```

---

## ❓ Preguntas Frecuentes

**P: ¿Cómo vuelvo al código desde REPL?**
R: `Ctrl + w + w` varias veces o `Ctrl + w + h`

**P: ¿Cómo cierro la UI?**
R: `Espacio + d + u` (toggle)

**P: ¿Puedo cambiar variables en REPL?**
R: ¡Sí! `mensaje = "nuevo valor"` y continúa

**P: ¿Cómo veo dentro de un dict?**
R: En SCOPES, posiciónate sobre el dict y presiona `Enter`

**P: REPL no responde**
R: Asegúrate de estar en modo INSERT (`i`)

---

¡Ahora ya sabes usar el debugger como un pro! 🚀
