-- Configuración básica de nvim-dap
local dap_status, dap = pcall(require, "dap")
if not dap_status then
  return
end

-- Configuración de signos para breakpoints
vim.fn.sign_define("DapBreakpoint", { text = "🔴", texthl = "", linehl = "", numhl = "" })
vim.fn.sign_define("DapBreakpointCondition", { text = "🟡", texthl = "", linehl = "", numhl = "" })
vim.fn.sign_define("DapLogPoint", { text = "📝", texthl = "", linehl = "", numhl = "" })
vim.fn.sign_define("DapStopped", { text = "▶️", texthl = "", linehl = "", numhl = "" })
vim.fn.sign_define("DapBreakpointRejected", { text = "🚫", texthl = "", linehl = "", numhl = "" })

-- Configuración de virtual text
local dap_virtual_text_status, dap_virtual_text = pcall(require, "nvim-dap-virtual-text")
if dap_virtual_text_status then
  dap_virtual_text.setup()
end

-- Función para detectar Python del entorno virtual
local function get_python_path()
  local venv = os.getenv("VIRTUAL_ENV")
  if venv then
    return venv .. "/bin/python"
  end
  
  local cwd = vim.fn.getcwd()
  local venv_paths = {
    cwd .. "/venv/bin/python",
    cwd .. "/env/bin/python",
    cwd .. "/.venv/bin/python",
    cwd .. "/env_test/bin/python",
  }
  
  for _, path in ipairs(venv_paths) do
    if vim.fn.executable(path) == 1 then
      return path
    end
  end
  
  return "python3"
end

-- Inicializar configuraciones de Python si no existen
dap.configurations.python = dap.configurations.python or {}

-- Configuración para FastAPI (usa Python del entorno virtual)
table.insert(dap.configurations.python, {
  type = 'python',
  request = 'launch',
  name = 'FastAPI (uvicorn)',
  module = 'uvicorn',
  args = function()
    -- Obtener nombre del archivo actual sin ruta ni extensión
    local file = vim.fn.expand('%:t:r')  -- Solo nombre: test_debug (sin ruta, sin .py)
    return {
      file .. ':app',
      '--reload',
      '--host', '0.0.0.0',
      '--port', '8000',
    }
  end,
  pythonPath = get_python_path(),
  jinja = true,
  console = 'integratedTerminal',
  cwd = '${workspaceFolder}',  -- Ejecuta desde el directorio del proyecto
})

-- Configuración alternativa con archivo fijo
table.insert(dap.configurations.python, {
  type = 'python',
  request = 'launch',
  name = 'FastAPI main:app',
  module = 'uvicorn',
  args = {
    'main:app',
    '--reload',
    '--host', '0.0.0.0',
    '--port', '8000',
  },
  pythonPath = get_python_path(),
  jinja = true,
  console = 'integratedTerminal',
  cwd = '${workspaceFolder}',
})

-- Configuración simple para archivo actual
table.insert(dap.configurations.python, {
  type = 'python',
  request = 'launch',
  name = 'Python: Archivo actual',
  program = '${file}',
  pythonPath = get_python_path(),
  console = 'integratedTerminal',
  cwd = '${workspaceFolder}',
})
