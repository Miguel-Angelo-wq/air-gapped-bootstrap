#!/bin/bash

curl -fLO https://github.com/neovim/neovim/releases/download/v0.12.4/nvim-linux-x86_64.appimage

chmod +x nvim-linux-x86_64.appimage

./nvim-linux-x86_64.appimage --appimage-extract

# Remove a versão anterior; senão o mv colocaria a nova DENTRO da antiga
sudo rm -rf /opt/nvim-latest
sudo mv squashfs-root /opt/nvim-latest

rm nvim-linux-x86_64.appimage

sudo ln -sf /opt/nvim-latest/usr/bin/nvim /usr/local/bin/nvim

hash -r

# Executa o Lazy sync em modo invisível e fecha logo depois de terminar
# (só funciona se a configuração do nvim com lazy.nvim já existir, ex: via dotfiles)
if [ -d "$HOME/.config/nvim" ]; then
    nvim --headless "+Lazy! sync" +qa
else
    echo "~/.config/nvim não encontrado; pulando Lazy sync (configure os dotfiles antes)."
fi
