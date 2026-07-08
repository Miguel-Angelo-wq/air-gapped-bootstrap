#!/bin/bash

set -e

#TODO include personal neovim configuration
#TODO add rclone to choices
echo "Começando a configuração..."

PYENV_VENV_NAME="yolo_env"


#=======Utilitários importantes=======:
#./packages/utils.sh
#echo "Começando instalação e configuração de pyenv, docker e vscode"
#./packages/pyenv.sh 
#./packages/docker.sh
#TODO FIX THIS: ./packages/vscode.sh
#You are trying to start Visual Studio Code as a super user which isnt recommended. If this was intended, please add the argument `--no-sandbox` and specify an alternate user data directory using the `--user-data-dir` argument.


#=======Ambientes vistuais Python=====:
read -p "Qual a versão do python gostaria de utilizar? (Ex 3.10.20)" python_version

./pyenv_environment/computer_vision_env.sh $python_version $PYENV_VENV_NAME
#./pyenv_environment/pdi_env.sh

git_configurado="false"

read -p "Gostaria de configurar o git para poder clonar no github? (y/n/s): " conf_git

#TODO
#spread these things apart. Git configuration should not be at the same batch as specific repositories
if [[ "$conf_git" =~ ^[YySs]$ ]]; then
	./github/git_config.sh
	./github/ssh-key_cfg.sh
	#TODO error in the alias creation
	./github/dotfiles.sh
elif [[ "$conf_git" =~ ^[Nn]$ ]]; then
	echo "Entendido. sem configuração no github por hora. "
else
    echo "Opção inválida. Assumindo 'não'..."
fi


conf_cvat="n"
if [[ "$conf_git" =~ ^[YySs]$ ]]; then
	read -p "Gostaria de configurar cvat local? (y/n/s): " conf_cvat
fi


if [[ "$conf_cvat" =~ ^[YySs]$ ]]; then
	./github/cvat_util.sh
fi


read -p "Gostaria de configurar o Zeal (para ver documentação de código localmente)? (y/n/s): " conf_zeal
if [[ "$conf_zeal" =~ ^[YySs]$ ]]; then
	./packages/zeal.sh
fi

download_models="n"
read -p "Gostaria de baixar modelos .pt da ultralytics? (y/n/s): " download_models
if [[ "$download_models" =~ ^[YySs]$ ]]; then
	~/.pyenv/versions/$PYENV_VENV_NAME/bin/python3 ./pt_models/download_models_ultralytics.py
fi


tests="n"
read -p "Gostaria de testar o uso da gpu? (y/n/s): " tests
if [[ "$tests" =~ ^[YySs]$ ]]; then
	~/.pyenv/versions/$PYENV_VENV_NAME/bin/python3 ./tests/test_model_and_gpu.py
fi

ollama="n"
read -p "Gostaria de instalar e configurar o ollama? (y/n/s): " ollama
if [[ "$ollama" =~ ^[YySs]$ ]]; then
	./Ollama/tmux_ollama.sh
	./Ollama/ollama.sh
fi
