#!/bin/bash

# Script para limpiar y reinstalar plugins de Neovim

echo "🧹 Limpiando instalación anterior de plugins..."

# Eliminar plugins compilados
rm -rf ~/.local/share/nvim/site/pack/packer
rm -rf ~/.config/nvim/plugin/packer_compiled.lua

# Eliminar cache de LSP y Mason
rm -rf ~/.local/share/nvim/mason
rm -rf ~/.local/state/nvim/lsp.log

echo "✅ Limpieza completada"
echo ""
echo "📦 Ahora abre Neovim y ejecuta los siguientes comandos:"
echo "   :PackerSync"
echo "   (espera a que termine)"
echo "   :MasonInstallAll"
echo "   (espera a que termine)"
echo ""
echo "Después de eso, cierra y vuelve a abrir Neovim."
echo ""
echo "Para configurar Copilot por primera vez, ejecuta:"
echo "   :Copilot setup"
