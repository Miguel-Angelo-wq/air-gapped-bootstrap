#!/bin/bash

sudo apt update
sudo apt install -y wget gpg apt-transport-https

# 2. Baixe a chave GPG da Microsoft e adicione ao seu sistema
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > packages.microsoft.gpg
sudo install -D -o root -g root -m 644 packages.microsoft.gpg /etc/apt/keyrings/packages.microsoft.gpg

# 3. Adicione o repositório oficial do VS Code
echo "deb [arch=amd64,arm64,armhf signed-by=/etc/apt/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" | sudo tee /etc/apt/sources.list.d/vscode.list > /dev/null

# 4. Remova o arquivo da chave que foi baixado (já foi copiado para o diretório correto)
rm -f packages.microsoft.gpg

# 5. Atualize o apt novamente para ler o novo repositório e instale o VS Code
sudo apt update
sudo apt install -y code


echo "Instalando extensões essenciais para Visão Computacional..."

# Python e ferramentas de Data Science/IA
code --install-extension ms-python.python
code --install-extension ms-toolsai.jupyter

# C++ (muito usado com OpenCV de alta performance)
code --install-extension ms-vscode.cpptools
code --install-extension ms-vscode.cmake-tools
code --install-extension twxs.cmake

# Docker (útil para containers de ML)
code --install-extension ms-azuretools.vscode-docker

echo "Extensões instaladas com sucesso!"

#Testando o vscode (sem abrir a janela):
echo "Testando vscode:"
code --version
