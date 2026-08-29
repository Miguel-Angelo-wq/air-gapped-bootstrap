curl -fLO https://github.com/neovim/neovim/releases/download/v0.12.4/nvim-linux-x86_64.appimage

chmod +x nvim-linux-x86_64.appimage

./nvim-linux-x86_64.appimage --appimage-extract

sudo mv squashfs-root /opt/nvim-latest

rm nvim-linux-x86_64.appimage

sudo ln -sf /opt/nvim-latest/usr/bin/nvim /usr/local/bin/nvim

hash -r

# Executa o Lazy sync em modo invisível e fecha logo depois de terminar
nvim --headless "+Lazy! sync" +qa
