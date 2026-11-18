#!/bin/bash
set -e

# Pasta onde o repositório será clonado (o "git clone ... ~/Documents/" antigo
# falhava porque ~/Documents não está vazio, e o cd apontava para outro caminho)
CVAT_DIR="$HOME/Documents/Projects/CVAT_Train_pipeline"

if ! command -v docker >/dev/null 2>&1; then
    echo "Erro: docker não instalado. Instale o docker antes de configurar o cvat."
    exit 1
fi

if [ -d "$CVAT_DIR/.git" ]; then
    echo "Repositório já existe em $CVAT_DIR. Atualizando submódulos..."
    git -C "$CVAT_DIR" submodule update --init --recursive
else
    mkdir -p "$(dirname "$CVAT_DIR")"
    git clone --recurse-submodules git@github.com:dev3mctech/CVAT_Training_and_Auto_Label.git "$CVAT_DIR"
fi

# Navegar até a pasta do cvat dentro do projeto
cd "$CVAT_DIR/cvat"

# Definir o host local (obrigatório toda vez antes de subir)
export CVAT_HOST=localhost

# Iniciar os containers em segundo plano.
# sudo porque o grupo docker só vale após logoff/login na primeira instalação.
sudo --preserve-env=CVAT_HOST docker compose up -d

echo "Repositório cvat_util clonado em $CVAT_DIR e container rodando!"
