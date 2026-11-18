#!/bin/bash

sudo apt update && sudo apt upgrade -y

sudo apt install -y make build-essential libssl-dev zlib1g-dev \
libbz2-dev libreadline-dev libsqlite3-dev wget curl llvm \
libncursesw5-dev xz-utils tk-dev libxml2-dev libxmlsec1-dev libffi-dev liblzma-dev

# O instalador falha se ~/.pyenv já existir, então só instala se necessário
if [ ! -d "$HOME/.pyenv" ]; then
    curl https://pyenv.run | bash
else
    echo "pyenv já instalado em ~/.pyenv. Pulando instalação."
fi

# Evita duplicar a configuração no ~/.bashrc a cada execução
if ! grep -q 'Pyenv Configuration' ~/.bashrc; then
    echo '#========Pyenv Configuration============' >> ~/.bashrc
    echo 'export PYENV_ROOT="$HOME/.pyenv"' >> ~/.bashrc
    echo 'command -v pyenv >/dev/null || export PATH="$PYENV_ROOT/bin:$PATH"' >> ~/.bashrc
    echo 'eval "$(pyenv init -)"' >> ~/.bashrc
    echo 'eval "$(pyenv virtualenv-init -)"' >> ~/.bashrc
    echo '#======================================' >> ~/.bashrc
fi

# NÃO usar "source ~/.bashrc" aqui: o .bashrc do Ubuntu retorna imediatamente
# em shells não-interativos (como este script), então o pyenv nunca entrava
# no PATH e o script terminava com erro 127, abortando o main.sh.
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

echo "Versão do pyenv:"
pyenv --version

echo "Versões do python 3 (CPython) disponíveis para instalação (últimas):"
pyenv install -l | grep -E '^\s*3\.[0-9]+\.[0-9]+$' | tail -n 15
