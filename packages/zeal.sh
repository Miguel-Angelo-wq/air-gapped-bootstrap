#!/bin/bash

echo "Instalando o Zeal..."
sudo apt update
sudo apt install -y zeal

# O Zeal armazena as documentações nesta pasta padrão do sistema
DOCSET_DIR="$HOME/.local/share/Zeal/Zeal/docsets"
mkdir -p "$DOCSET_DIR"

echo "Preparando para baixar as documentações via terminal..."

# Função para pacotes OFICIAIS
install_official_docset() {
    local DOC_NAME=$1
    echo "Baixando docset oficial: $DOC_NAME..."
    wget -qO- "http://newyork.kapeli.com/feeds/${DOC_NAME}.tgz" | tar -xz -C "$DOCSET_DIR"
    echo "$DOC_NAME instalado com sucesso!"
}

# Função genérica para pacotes da COMUNIDADE (fornecendo URL direta)
install_custom_docset() {
    local DOC_NAME=$1
    local URL=$2
    echo "Baixando docset da comunidade: $DOC_NAME..."
    wget -qO- "$URL" | tar -xz -C "$DOCSET_DIR"
    echo "$DOC_NAME instalado com sucesso!"
}

# 1. Baixando ferramentas base (Oficiais)
install_official_docset "Python_3"
install_official_docset "C++"
install_official_docset "CMake"
install_official_docset "Bash"
install_official_docset "Markdown"

# 2. Baixando pacotes de Machine Learning (Comunidade)
# PyTorch (via repositório popular da comunidade)
install_custom_docset "PyTorch" "https://github.com/iamaziz/PyTorch-docset/raw/master/PyTorch.tgz"

# TensorFlow (via repositório popular da comunidade)
# (Usando a release 2.x mais estável empacotada pela comunidade)
install_custom_docset "TensorFlow" "https://github.com/ppwwyyxx/dash-docset-tensorflow/releases/download/2.4.0rc0/TensorFlow-2.4.0.tgz"

echo "Zeal e todas as documentações foram instalados!"
