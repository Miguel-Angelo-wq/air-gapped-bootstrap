#!/bin/bash

# Cria o diretório de fontes local, caso não exista
mkdir -p ~/.local/share/fonts

# Baixa a fonte (exemplo com a JetBrainsMono Nerd Font)
TMP_DIR="$(mktemp -d)"
wget -O "$TMP_DIR/JetBrainsMono.zip" https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip

# Descompacta numa subpasta própria (-o sobrescreve sem perguntar ao reinstalar)
unzip -o "$TMP_DIR/JetBrainsMono.zip" -d ~/.local/share/fonts/JetBrainsMono

# Atualiza o cache de fontes do sistema
fc-cache -f

# Limpa o arquivo zip baixado
rm -rf "$TMP_DIR"

echo "Fonte baixada com sucesso! Selecione a fonte correta na configuração do seu terminal."
