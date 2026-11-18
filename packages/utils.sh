#!/bin/bash

sudo apt update

#Utilitários comuns
sudo apt install -y wget gpg apt-transport-https
sudo apt install -y zip unzip xsel xclip curl 
sudo apt install -y tmux htop tree 
sudo apt install -y python3-pip pipx
# Coloca ~/.local/bin no PATH (onde o pipx instala os executáveis)
pipx ensurepath
sudo apt install -y smartmontools

#Mídia
sudo apt install -y mpv #vídeos
sudo apt install -y feh #imagens

#Camera
sudo apt install -y v4l-utils ffmpeg

#Navegação no terminal
sudo apt install -y ranger

#Documentação (zeal é instalado em packages/zeal.sh)
pipx install tldr
pipx install netron #analisar modelos .onnx (rknn e .pt funcionam, mas não são tão legíveis)
#netron seu_modelo.onnx

#Editor de texto (para neovim)
sudo apt install -y luarocks
sudo apt install -y python3-neovim

#Node js
sudo apt install -y nodejs npm 

#C/C++ 
sudo apt install -y make ninja-build gdb valgrind clang-format
sudo apt install -y libopencv-dev g++ cmake
sudo apt install -y libgtest-dev clang-tidy
sudo apt install -y clangd

#Ferramentas de Rede
sudo apt install -y net-tools nmap openssh-server sshpass

#Comunicação serial (placas embarcadas)
sudo apt install -y minicom picocom usbutils i2c-tools

#Montar repositório sync no host
sudo apt install -y sshfs
