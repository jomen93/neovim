# 🖥️ Guía Completa de TMUX - Persistencia de Sesiones

## ✅ Configuración Instalada

Ya tienes todo configurado para que tus sesiones de tmux persistan entre reinicios:

- ✅ **TPM** (Tmux Plugin Manager) instalado
- ✅ **tmux-resurrect**: Guardar/restaurar sesiones manualmente
- ✅ **tmux-continuum**: Auto-guardar cada 15 minutos + auto-restaurar al iniciar

## 🚀 Primeros Pasos (IMPORTANTE)

### 1. Instalar los Plugins (solo una vez)

Abre tmux y ejecuta:

```bash
tmux
```

Dentro de tmux, presiona:
```
Ctrl-a + I  (Ctrl-a, luego Shift+i)
```

Verás un mensaje: "TMUX environment reloaded. Done, press ESCAPE to continue."

¡Listo! Los plugins están instalados.

### 2. Verificar la Instalación

Sal y vuelve a entrar a tmux:
```bash
exit  # o Ctrl-d
tmux
```

Si ves el mensaje "Tmux restored" al iniciar, ¡funciona perfectamente!

---

## 🎯 Uso Diario

### Auto-Guardado (Automático)

**No necesitas hacer nada.** Las sesiones se guardan automáticamente cada 15 minutos.

### Guardar Manualmente (Opcional)

Si quieres guardar el estado actual inmediatamente:
```
Ctrl-a + Ctrl-s
```

Verás: "Saving tmux environment... Done!"

### Restaurar Manualmente (Opcional)

Si quieres restaurar una sesión guardada previamente:
```
Ctrl-a + Ctrl-r
```

Verás: "Restoring tmux environment... Done!"

---

## 🔑 Atajos Clave (Configuración Personalizada)

### Prefix Cambiado
- **Nuevo prefix**: `Ctrl-a` (más cómodo que `Ctrl-b`)
- **Nota**: Todos los atajos usan `Ctrl-a` como prefix

### Gestión de Sesiones
| Atajo | Acción |
|-------|--------|
| `tmux` | Iniciar nueva sesión |
| `tmux new -s nombre` | Nueva sesión con nombre |
| `tmux ls` | Listar sesiones |
| `tmux attach -t nombre` | Adjuntar a sesión |
| `tmux kill-session -t nombre` | Cerrar sesión |
| `Ctrl-a + d` | Detach (salir sin cerrar) |

### Ventanas (Tabs)
| Atajo | Acción |
|-------|--------|
| `Ctrl-a + c` | Nueva ventana |
| `Ctrl-a + ,` | Renombrar ventana |
| `Ctrl-a + n` | Siguiente ventana |
| `Ctrl-a + p` | Ventana anterior |
| `Ctrl-a + 0-9` | Ir a ventana N |
| `Ctrl-a + &` | Cerrar ventana |

### Paneles (Splits)
| Atajo | Acción |
|-------|--------|
| `Ctrl-a + \|` | Split vertical |
| `Ctrl-a + -` | Split horizontal |
| `Ctrl-a + h/j/k/l` | Navegar paneles (vim-style) |
| `Ctrl-a + H/J/K/L` | Redimensionar paneles |
| `Ctrl-a + x` | Cerrar panel actual |
| `Ctrl-a + z` | Zoom panel (toggle) |

### Otros
| Atajo | Acción |
|-------|--------|
| `Ctrl-a + r` | Recargar configuración |
| `Ctrl-a + [` | Modo copia (scroll) |
| `Ctrl-a + ?` | Ver todos los atajos |

---

## 📂 Workflow Recomendado

### Ejemplo: Desarrollo Web

```bash
# Crear sesión para proyecto
tmux new -s webdev

# Ventana 1: Editor
nvim

# Nueva ventana para servidor (Ctrl-a + c)
npm run dev

# Nueva ventana para git (Ctrl-a + c)
git status

# Split vertical para logs (Ctrl-a + |)
tail -f logs/app.log

# Detach cuando termines (Ctrl-a + d)
```

**Al día siguiente:**
```bash
tmux attach -t webdev
```

¡Todo estará exactamente como lo dejaste! 🎉

---

## 🔄 Cómo Funciona la Persistencia

1. **Auto-guardado**: Cada 15 minutos, tmux-continuum guarda:
   - Layout de paneles y ventanas
   - Directorios de trabajo
   - Programas en ejecución (bash, nvim, etc.)

2. **Auto-restauración**: Al iniciar tmux después de reiniciar, se restaura:
   - Todas las sesiones
   - Todas las ventanas y paneles
   - Directorios de trabajo
   - Procesos (se reinician automáticamente)

3. **Archivos guardados**: Se almacenan en:
   ```bash
   ~/.tmux/resurrect/
   ```

---

## ⚠️ Limitaciones y Notas

### ✅ Se Restaura Automáticamente:
- Layout de ventanas/paneles
- Directorios de trabajo
- Comandos básicos (nvim, bash, ssh, etc.)

### ❌ NO se Restaura (por diseño):
- Servidores web en ejecución (npm, uvicorn, etc.)
- Conexiones SSH activas
- Programas interactivos con estado complejo

**Solución**: Usa scripts de inicio o tmuxinator para workflows complejos.

---

## 🛠️ Troubleshooting

### Problema: "Los plugins no se instalan"
```bash
# Verifica que TPM existe
ls ~/.tmux/plugins/tpm

# Reinstala manualmente
~/.tmux/plugins/tpm/bin/install_plugins
```

### Problema: "No restaura después de reiniciar"
```bash
# Verifica que continuum está activo
tmux show-options -g | grep continuum

# Debe mostrar:
# @continuum-restore "on"
# @continuum-save-interval "15"
```

### Problema: "Prefix no funciona (sigue siendo Ctrl-b)"
```bash
# Recarga configuración
tmux source-file ~/.tmux.conf

# O dentro de tmux:
Ctrl-a + r
```

### Problema: "Sesiones duplicadas después de restaurar"
```bash
# Lista sesiones
tmux ls

# Mata sesiones viejas
tmux kill-session -t nombre_viejo
```

---

## 🚀 Opcional: Auto-iniciar TMUX al Login

Si quieres que tmux se inicie automáticamente al abrir la terminal, añade a `~/.zshrc`:

```bash
# Auto-attach a tmux o crear sesión "main"
if command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
    # Si existe sesión "main", adjuntar; sino, crear
    tmux attach -t main || tmux new -s main
fi
```

**Advertencia**: Esto puede interferir con scripts que no esperan tmux. Úsalo solo si trabajas principalmente en tmux.

---

## 🔧 Configuración Avanzada

### Cambiar Intervalo de Auto-guardado

Edita `~/.tmux.conf`:
```bash
# Cambiar de 15 a 5 minutos
set -g @continuum-save-interval '5'
```

Luego recarga:
```bash
tmux source-file ~/.tmux.conf
```

### Deshabilitar Auto-restauración

Si solo quieres auto-guardado pero no auto-restauración:
```bash
# En ~/.tmux.conf
set -g @continuum-restore 'off'
```

### Ver Última Vez que se Guardó

Añade a status bar en `~/.tmux.conf`:
```bash
set -g status-right 'Guardado: #{continuum_status} | %H:%M'
```

---

## 📚 Recursos Adicionales

- [tmux cheatsheet](https://tmuxcheatsheet.com/)
- [tmux-resurrect docs](https://github.com/tmux-plugins/tmux-resurrect)
- [tmux-continuum docs](https://github.com/tmux-plugins/tmux-continuum)
- [Awesome tmux](https://github.com/rothgar/awesome-tmux)

---

## 🎉 Resumen Rápido

1. **Instalar plugins**: `Ctrl-a + I` (solo una vez)
2. **Trabajar normalmente**: Las sesiones se guardan automáticamente
3. **Reiniciar**: Al volver a abrir tmux, todo se restaura automáticamente
4. **Guardar manual** (opcional): `Ctrl-a + Ctrl-s`
5. **Restaurar manual** (opcional): `Ctrl-a + Ctrl-r`

**¡Ya no perderás tus sesiones al reiniciar!** 🚀

---

**Creado**: 2025-11-04  
**Configuración**: `~/.tmux.conf`  
**Plugins**: TPM, tmux-resurrect, tmux-continuum
