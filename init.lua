-- ~/.config/nvim/init.lua

-- 1. Instalación automática de lazy.nvim (Gestor de plugins moderno)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- 2. Configuración de opciones básicas
vim.g.mapleader = " " -- Tecla líder es Espacio
vim.opt.number = true -- Números de línea
vim.opt.relativenumber = true -- Números relativos
vim.opt.termguicolors = true -- Colores verdaderos
vim.opt.clipboard = "unnamedplus" -- Usar portapapeles del sistema (copiar entre sesiones)
vim.opt.laststatus = 3 -- Barra de estado global (Crea bordes reales entre todas las ventanas)
vim.opt.fillchars = {
  horiz = '━',
  horizup = '┻',
  horizdown = '┳',
  vert = '┃',
  vertleft = '┫',
  vertright = '┣',
  verthoriz = '╋',
  eob = ' ',
}

-- Atajos para redimensionar ventanas (Splits)
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Reducir ancho" })
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Aumentar ancho" })
vim.keymap.set("n", "<C-Up>", ":resize -2<CR>", { desc = "Reducir alto" })
vim.keymap.set("n", "<C-Down>", ":resize +2<CR>", { desc = "Aumentar alto" })

-- Atajos para moverse entre ventanas (Más rápido que Ctrl+w h/j/k/l)
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Ir a la ventana izquierda" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Ir a la ventana abajo" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Ir a la ventana arriba" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Ir a la ventana derecha" })

-- 3. Lista de Plugins
require("lazy").setup({
  -- El tema de colores (Muy bonito)
  { 
    "catppuccin/nvim", 
    name = "catppuccin", 
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "macchiato", -- Opciones: latte, frappe, macchiato, mocha
        transparent_background = true, -- Fondo transparente para ver tu terminal
        custom_highlights = function(colors)
          return {
            WinSeparator = { fg = colors.yellow, bold = true }, -- Línea amarilla brillante y negrita
            NvimTreeWinSeparator = { fg = colors.yellow, bold = true },
          }
        end
      })
      vim.cmd.colorscheme "catppuccin"
    end
  },

  -- Efecto de Foco (Oscurecer ventanas inactivas)
  {
    "levouh/tint.nvim",
    config = function()
      require("tint").setup({
        tint = -45,  -- Qué tanto oscurecer (-45 es bastante visible)
        saturation = 0.6, -- Desaturar un poco las inactivas
      })
    end
  },

  -- Barra de estado bonita (Lualine)
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function() require('lualine').setup({ options = { theme = 'catppuccin' } }) end
  },

  -- Árbol de archivos (NvimTree)
  {
    "nvim-tree/nvim-tree.lua",
    config = function() 
      require("nvim-tree").setup({
        view = {
          width = 30,
        },
        renderer = {
          group_empty = true,
        },
        filters = {
          dotfiles = true,
        },
        actions = {
          open_file = {
            quit_on_open = false,
            eject = true,
            resize_window = true,
            window_picker = {
              enable = true,
              picker = "default",
              chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890",
              exclude = {
                filetype = { "notify", "packer", "qf", "diff", "fugitive", "fugitiveblame" },
                buftype = { "nofile", "terminal", "help" },
              },
            },
          },
        },
      })
      
      -- Abrir automáticamente al iniciar
      local function open_nvim_tree(data)
        -- buffer is a directory
        local directory = vim.fn.isdirectory(data.file) == 1

        if not directory and data.file ~= "" then
           -- open the tree, find the file but don't focus it
           require("nvim-tree.api").tree.toggle({ focus = false, find_file = true, })
           return
        end
        
        -- open the tree
        require("nvim-tree.api").tree.open()
      end

      vim.api.nvim_create_autocmd({ "VimEnter" }, { callback = open_nvim_tree })
    end
  },
  
  -- Iconos
  "nvim-tree/nvim-web-devicons",

  -- Mejor resaltado de sintaxis (Treesitter)
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        -- A list of parser names, or "all" (the five listed parsers should always be installed)
        ensure_installed = { "c", "lua", "vim", "vimdoc", "query", "python", "javascript", "typescript", "html", "css", "bash", "json", "markdown" },
        
        -- Install parsers synchronously (only applied to `ensure_installed`)
        sync_install = false,

        -- Automatically install missing parsers when entering buffer
        auto_install = true,

        highlight = {
          enable = true, -- false will disable the whole extension
          additional_vim_regex_highlighting = false,
        },
        indent = { enable = true },
      })
    end
  },

  -- Guías de indentación bonitas
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    opts = {},
    config = function()
        require("ibl").setup()
    end
  },

  -- Telescope (Buscador potente)
  {
    'nvim-telescope/telescope.nvim', tag = '0.1.6',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
      local builtin = require('telescope.builtin')
      require('telescope').setup({})
      
      -- Atajos de teclado para Telescope
      vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope Buscar Archivos' })
      vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope Buscar Texto' })
      vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope Buffers Abiertos' })
      vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope Ayuda' })
    end
  },

  -- GitHub Copilot (Autocompletado IA)
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    config = function()
      require("copilot").setup({
        suggestion = { 
          enabled = true,
          auto_trigger = true,
          keymap = {
            accept = "<C-l>", -- Ctrl+l para aceptar sugerencia
            next = "<M-]>",
            prev = "<M-[>",
          },
        },
        panel = { enabled = false },
      })
    end,
  },

  -- Copilot Chat (Tu Agente Inteligente)
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    branch = "canary",
    dependencies = {
      { "zbirenbaum/copilot.lua" },
      { "nvim-lua/plenary.nvim" },
    },
    opts = {
      model = 'gpt-4o', -- Usar el modelo Omni (Más rápido y potente)
      show_help = "yes",
      context = "buffers", -- Por defecto, usar todos los buffers abiertos como contexto
      prompts = {
        Explain = "Explica cómo funciona este código.",
        Review = "Revisa este código y sugiere mejoras.",
        Tests = "Genera pruebas unitarias para este código.",
        Fix = "Corrige este código.",
      },
    },
    keys = {
      { "<leader>cc", ":CopilotChatToggle<cr>", desc = "Copilot Chat" },
      { "<leader>ce", ":CopilotChatExplain<cr>", desc = "Copilot Explain" },
      { "<leader>cf", ":CopilotChatFix<cr>", desc = "Copilot Fix" },
      -- Guardar y Cargar Chats
      { "<leader>cs", function()
          local name = vim.fn.input("Nombre del chat a guardar: ")
          if name ~= "" then
            vim.cmd("CopilotChatSave " .. name)
          end
        end, desc = "Copilot Guardar Chat" 
      },
      { "<leader>cl", function()
          local path = vim.fn.stdpath("data") .. "/copilotchat_history"
          local chats = {}
          
          -- Leer archivos del directorio de historial
          local p = io.popen('ls "' .. path .. '" 2>/dev/null')
          if p then
            for file in p:lines() do
              -- Eliminar la extensión .json para mostrar y cargar
              local name = file:gsub("%.json$", "")
              table.insert(chats, name)
            end
            p:close()
          end

          if #chats == 0 then
            print("No hay chats guardados en " .. path)
            return
          end

          vim.ui.select(chats, { prompt = "Selecciona un Chat para cargar:" }, function(selected)
            if selected then
              -- Usar pcall para evitar errores si el comando falla
              local success, err = pcall(function()
                vim.cmd("CopilotChatLoad " .. selected)
              end)
              
              if success then
                print("Chat cargado: " .. selected)
              else
                print("Error al cargar chat: " .. err)
              end
            end
          end)
        end, desc = "Copilot Cargar Chat" 
      },
    },
  },

  -- Gemini / Multi-Agent Chat (CodeCompanion)
  {
    "olimorris/codecompanion.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("codecompanion").setup({
        strategies = {
          chat = { adapter = "gemini" },
          inline = { adapter = "gemini" },
          agent = { adapter = "gemini" },
        },
      })
    end,
    keys = {
      { "<leader>gc", "<cmd>CodeCompanionChat Toggle<cr>", desc = "Gemini Chat" },
      { "<leader>ga", "<cmd>CodeCompanionActions<cr>", desc = "Gemini Actions" },
    },
  },

  -- =================================================================
  -- LSP & Autocompletado (La inteligencia de VS Code en Neovim)
  -- =================================================================
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",           -- Instalador de servidores (Python, JS, etc.)
      "williamboman/mason-lspconfig.nvim", -- Puente entre Mason y LSP
      "hrsh7th/cmp-nvim-lsp",              -- Autocompletado para LSP
      "hrsh7th/cmp-buffer",                -- Autocompletado de palabras en el buffer
      "hrsh7th/cmp-path",                  -- Autocompletado de rutas de archivos
      "hrsh7th/cmp-cmdline",               -- Autocompletado en la línea de comandos
      "hrsh7th/nvim-cmp",                  -- Motor de autocompletado principal
      "L3MON4D3/LuaSnip",                  -- Motor de snippets
      "saadparwaiz1/cmp_luasnip",          -- Soporte de snippets para autocompletado
    },
    config = function()
      -- 1. Configurar Mason (El instalador)
      require("mason").setup()
      require("mason-lspconfig").setup({
        -- Aquí definimos qué servidores instalar automáticamente
        ensure_installed = { "lua_ls", "pyright", "ts_ls", "html", "cssls" },
        handlers = {
          function(server_name)
            require("lspconfig")[server_name].setup {
              capabilities = require("cmp_nvim_lsp").default_capabilities(),
            }
          end,
        },
      })

      -- 2. Configurar Autocompletado (CMP)
      local cmp = require("cmp")
      cmp.setup({
        snippet = {
          expand = function(args)
            require("luasnip").lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ['<C-b>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),
          ['<C-Space>'] = cmp.mapping.complete(), -- Ctrl+Espacio para forzar menú
          ['<C-e>'] = cmp.mapping.abort(),
          ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Enter para confirmar
        }),
        sources = cmp.config.sources({
          { name = 'nvim_lsp' }, -- Sugerencias del lenguaje
          { name = 'luasnip' },  -- Snippets
        }, {
          { name = 'buffer' },   -- Palabras del texto
        })
      })

      -- 3. Atajos de Teclado para LSP (Cuando abres un archivo de código)
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('UserLspConfig', {}),
        callback = function(ev)
          local opts = { buffer = ev.buf }
          
          -- ESTOS SON LOS ATAJOS IMPORTANTES:
          vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts) -- Go to Definition (Como Ctrl+Click)
          vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)       -- Ver documentación (Hover)
          vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts) -- Ir a implementación
          vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts) -- Ver referencias (dónde se usa)
          vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts) -- Renombrar variable en todo el proyecto
          vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts) -- Acciones de código (Quick Fix)
        end,
      })
    end
  },

  -- =================================================================
  -- Debugging (DAP) - Configurado para Docker (Puerto 5678)
  -- =================================================================
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "theHamsta/nvim-dap-virtual-text", -- Texto fantasma con valores de variables
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")
      
      require("nvim-dap-virtual-text").setup()
      dapui.setup()

      -- Abrir/Cerrar UI automáticamente
      dap.listeners.before.attach.dapui_config = function() dapui.open() end
      dap.listeners.before.launch.dapui_config = function() dapui.open() end
      dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
      dap.listeners.before.event_exited.dapui_config = function() dapui.close() end

      -- 1. Adaptador Python (Conexión al puerto 5678)
      dap.adapters.python = {
        type = 'server',
        host = '127.0.0.1',
        port = 5678,
      }

      -- 2. Configuración para Docker
      dap.configurations.python = {
        {
          type = 'python',
          request = 'attach',
          name = "Docker: Attach Remote (5678)",
          connect = {
            host = "127.0.0.1",
            port = 5678,
          },
          pathMappings = {
            {
              localRoot = vim.fn.getcwd(), -- Carpeta actual (donde abres nvim)
              remoteRoot = "/app",         -- Carpeta raíz en Docker
            },
            -- A veces es necesario ser explícito con la carpeta src
            {
              localRoot = vim.fn.getcwd() .. "/src",
              remoteRoot = "/app/src",
            },
          },
        },
      }

      -- Atajos de Debugging (Alternativos con Leader para teclados 60%/Mac)
      vim.keymap.set('n', '<leader>db', dap.toggle_breakpoint, { desc = "Debug: Breakpoint" })
      vim.keymap.set('n', '<leader>dc', dap.continue, { desc = "Debug: Iniciar/Continuar (F5)" })
      vim.keymap.set('n', '<leader>dn', dap.step_over, { desc = "Debug: Paso Siguiente (F10)" })
      vim.keymap.set('n', '<leader>di', dap.step_into, { desc = "Debug: Entrar en Función (F11)" })
      vim.keymap.set('n', '<leader>do', dap.step_out, { desc = "Debug: Salir de Función (F12)" })
      
      -- Mantener los F-keys por si acaso
      vim.keymap.set('n', '<F5>', dap.continue)
      vim.keymap.set('n', '<F10>', dap.step_over)
      vim.keymap.set('n', '<F11>', dap.step_into)
      vim.keymap.set('n', '<F12>', dap.step_out)
    end
  },
})

-- =================================================================
-- Configuración Extra
-- =================================================================

-- Salir del modo terminal con Esc Esc (Mucho más fácil)
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = "Salir modo terminal" })

