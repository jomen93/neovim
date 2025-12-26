#!/bin/bash

echo "🚀 Instalación completa de Neovim configuración"
echo ""

# Verificar versión de Neovim
echo "📋 Verificando versión de Neovim..."
nvim_version=$(nvim --version | head -n 1)
echo "   $nvim_version"
echo ""

# Limpiar instalación anterior
echo "🧹 Limpiando instalación anterior..."
rm -rf ~/.local/share/nvim/site/pack/packer
rm -rf ~/.config/nvim/plugin/packer_compiled.lua
rm -rf ~/.local/share/nvim/mason
rm -rf ~/.local/state/nvim/lsp.log
echo "✅ Limpieza completada"
echo ""

# Instalar dependencias del sistema si no están instaladas
echo "📦 Verificando dependencias del sistema..."

# Verificar ripgrep
if ! command -v rg &> /dev/null; then
    echo "   Instalando ripgrep..."
    sudo apt install ripgrep -y
else
    echo "   ✓ ripgrep ya está instalado"
fi

# Verificar fd-find
if ! command -v fd &> /dev/null; then
    echo "   Instalando fd-find..."
    sudo apt install fd-find -y
else
    echo "   ✓ fd-find ya está instalado"
fi

# Verificar build-essential para telescope-fzf
if ! dpkg -l | grep -q build-essential; then
    echo "   Instalando build-essential..."
    sudo apt install build-essential -y
else
    echo "   ✓ build-essential ya está instalado"
fi

# Verificar git
if ! command -v git &> /dev/null; then
    echo "   Instalando git..."
    sudo apt install git -y
else
    echo "   ✓ git ya está instalado"
fi

echo ""
echo "✅ Todas las dependencias del sistema están instaladas"
echo ""
echo "📝 Próximos pasos:"
echo ""
echo "1. Abre Neovim:"
echo "   nvim"
echo ""
echo "2. Ejecuta dentro de Neovim:"
echo "   :PackerSync"
echo "   (Espera a que termine la instalación)"
echo ""
echo "3. Cierra y vuelve a abrir Neovim"
echo ""
echo "4. Para configurar Copilot (opcional):"
echo "   :Copilot setup"
echo ""
echo "5. Para verificar la salud de Neovim:"
echo "   :checkhealth"
echo ""
