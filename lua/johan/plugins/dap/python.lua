-- Configuración de DAP para Python
local dap_python_status, dap_python = pcall(require, "dap-python")
if not dap_python_status then
  return
end

-- Función para detectar el Python del entorno virtual activo
local function get_python_path()
  -- 1. Primero busca VIRTUAL_ENV (entorno activado en terminal)
  local venv = os.getenv("VIRTUAL_ENV")
  if venv then
    return venv .. "/bin/python"
  end
  
  -- 2. Busca venv en el workspace actual
  local cwd = vim.fn.getcwd()
  local venv_paths = {
    cwd .. "/venv/bin/python",
    cwd .. "/env/bin/python",
    cwd .. "/.venv/bin/python",
    cwd .. "/env_test/bin/python",  -- Tu entorno específico
  }
  
  for _, path in ipairs(venv_paths) do
    if vim.fn.executable(path) == 1 then
      return path
    end
  end
  
  -- 3. Fallback a python3 global
  return "python3"
end

-- Configurar con el Python detectado
local python_path = get_python_path()
dap_python.setup(python_path)

-- Imprimir qué Python se está usando (para debug)
vim.notify("DAP usando Python: " .. python_path, vim.log.levels.INFO)

-- Métodos de prueba personalizados
dap_python.test_runner = "pytest"
