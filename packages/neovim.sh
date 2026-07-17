curl -O https://github.com/neovim/neovim/releases/download/v0.12.4/nvim-linux-arm64.appimage
./nvim-linux-x86_64.appimage --appimage-extract

#testing neovim 
#./squashfs-root/usr/bin/nvim

sudo mv squashfs-root /opt/nvim-latest

rm nvim-linux-x86_64.appimage

sudo ln -sf /opt/nvim-latest/usr/bin/nvim /usr/local/bin/nvim

hash -r
