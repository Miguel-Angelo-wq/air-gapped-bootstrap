#!/bin/bash
set -e

# Interrompe a execução caso qualquer comando falhe
if [ -z "$1" ]; then
    echo "Erro: Você deve passar a versão do Python como parâmetro."
    echo "Uso: $0 <versao_do_python> <venv_name>"
    echo "Exemplo: $0 3.10.13 yolo_env"
    exit 1
fi


if [ -z "$2" ]; then
    echo "Erro: Você deve passar o nome do ambiente virtual como parâmetro."
    echo "Uso: $0 <versao_do_python> <venv_name>"
    echo "Exemplo: $0 3.10.13 yolo_env"
    exit 1
fi


PYTHON_VERSION=$1
VENV_NAME=$2

echo "=== Configurando ambiente para Ultralytics ==="

# 1. Carregar pyenv
if [ -d "$HOME/.pyenv" ]; then
    export PYENV_ROOT="$HOME/.pyenv"
    export PATH="$PYENV_ROOT/bin:$PATH"
    eval "$(pyenv init -)"
fi

if ! command -v pyenv >/dev/null 2>&1; then
    echo "Erro: 'pyenv' não detectado."
    exit 1
fi

# 2. Instalar versão do Python, se necessário
if ! pyenv versions --bare | grep -Fx "$PYTHON_VERSION" >/dev/null 2>&1; then
    echo "Instalando Python $PYTHON_VERSION..."
    pyenv install "$PYTHON_VERSION"
fi

# 3. Criar ambiente virtual (yolo_env)
if ! pyenv versions --bare | grep -Fx "$VENV_NAME" >/dev/null 2>&1; then
    echo "Criando o ambiente virtual '$VENV_NAME'..."
    pyenv virtualenv "$PYTHON_VERSION" "$VENV_NAME"
else
    echo "Ambiente virtual '$VENV_NAME' já existe."
fi

# Caminho absoluto do pip dentro do ambiente isolado
PYENV_BIN_PATH="$(pyenv root)/versions/$VENV_NAME/bin"

echo "Atualizando pip..."
"$PYENV_BIN_PATH/pip" install --upgrade pip

# 4. Verificação de GPU NVIDIA e Instalação do PyTorch
echo "Verificando hardware de vídeo..."

if command -v nvidia-smi >/dev/null 2>&1; then
    echo "✔ GPU NVIDIA e drivers detectados!"
    echo "Instalando PyTorch com suporte a CUDA (Aceleração por GPU)..."
    # Instala o PyTorch direcionado ao index oficial com CUDA 12.1
    "$PYENV_BIN_PATH/pip" install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121
else
    echo "✖ Nenhuma GPU NVIDIA detectada (ou nvidia-smi indisponível)."
    echo "Instalando PyTorch na versão CPU..."
    "$PYENV_BIN_PATH/pip" install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu
fi

# 5. Instalar o Ultralytics
echo "Instalando pacote Ultralytics (YOLO)..."
"$PYENV_BIN_PATH/pip" install ultralytics

# 6. Validação final via Python
echo "=== Testando configuração da GPU no PyTorch ==="
"$PYENV_BIN_PATH/python" -c "
import torch
print(f'PyTorch versão: {torch.__version__}')
if torch.cuda.is_available():
    print(f'✔ Sucesso! GPU detectada: {torch.cuda.get_device_name(0)}')
else:
    print('Atenção: PyTorch está rodando via CPU.')
"

echo "=== Processo finalizado com sucesso! ==="
echo "Ative o ambiente com:"
echo "pyenv activate $VENV_NAME"
