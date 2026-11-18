#!/bin/bash
set -e
#USAGE: ./configurar_ambiente.sh 3.10.13 meu_ambiente

# Faz o script parar imediatamente se qualquer comando falhar

PYTHON_VERSION=$1
VENV_NAME=$2

# 1. Verificar se o parâmetro da versão do Python foi passado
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


echo "=== Iniciando a verificação do ambiente ==="

# 2. Garantir que o pyenv está acessível no contexto deste script
# (Scripts shell às vezes não carregam o mecanismo do pyenv automaticamente)
if [ -d "$HOME/.pyenv" ]; then
    export PYENV_ROOT="$HOME/.pyenv"
    export PATH="$PYENV_ROOT/bin:$PATH"
    eval "$(pyenv init -)"
fi

# Verificar se o executável do pyenv existe
if ! command -v pyenv >/dev/null 2>&1; then
    echo "Erro: O 'pyenv' não foi detectado ou não está configurado no seu PATH."
    echo "Certifique-se de que ele está instalado e configurado corretamente no seu ~/.bashrc."
    exit 1
fi

# Verificar se o plugin virtualenv está ativo
if ! pyenv hooks virtualenv >/dev/null 2>&1; then
    echo "Erro: O plugin 'pyenv-virtualenv' não foi encontrado ou não está configurado."
    exit 1
fi

echo "✔ pyenv e pyenv-virtualenv detectados."

# 3. Verificar se a versão do Python solicitada está instalada
echo "Verificando a existência do Python $PYTHON_VERSION..."
if ! pyenv versions --bare | grep -Fx "$PYTHON_VERSION" >/dev/null 2>&1; then
    echo "A versão $PYTHON_VERSION não está instalada. Iniciando instalação via pyenv..."
    echo "Isso pode demorar alguns minutos (compilando do código-fonte)..."
    pyenv install "$PYTHON_VERSION"
    echo "✔ Python $PYTHON_VERSION instalado com sucesso."
else
    echo "✔ Python $PYTHON_VERSION já está instalado localmente."
fi

# 4. Verificar se o ambiente virtual 'pdi' já existe
echo "Verificando o ambiente virtual '$VENV_NAME'..."
if pyenv versions --bare | grep -Fx "$VENV_NAME" >/dev/null 2>&1; then
    echo "O ambiente virtual '$VENV_NAME' já existe."
else
    echo "Criando o ambiente virtual '$VENV_NAME' utilizando o Python $PYTHON_VERSION..."
    pyenv virtualenv "$PYTHON_VERSION" "$VENV_NAME"
    echo "✔ Ambiente virtual '$VENV_NAME' criado com sucesso."
fi

# 5. Instalar o opencv-python utilizando o pip do próprio ambiente virtual
PYENV_BIN_PATH="$(pyenv root)/versions/$VENV_NAME/bin"

if [ -f "$PYENV_BIN_PATH/pip" ]; then
    echo "Atualizando o pip no ambiente '$VENV_NAME'..."
    "$PYENV_BIN_PATH/pip" install --upgrade pip

    echo "Instalando o 'opencv-python'..."
    "$PYENV_BIN_PATH/pip" install opencv-python

    echo "✔ 'opencv-python' instalado com sucesso no ambiente '$VENV_NAME'!"
else
    echo "Erro crítico: Não foi possível localizar o executável do pip em: $PYENV_BIN_PATH"
    exit 1
fi

echo "=== Processo finalizado com sucesso! ==="
echo "Para ativar o seu novo ambiente, utilize o comando abaixo:"
echo "pyenv activate $VENV_NAME"
