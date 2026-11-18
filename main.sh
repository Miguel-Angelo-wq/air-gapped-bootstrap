#!/bin/bash

set -e

# Rodar como usuário normal: com sudo, $HOME vira /root e pyenv, git, chaves ssh,
# dotfiles e grupo docker são configurados para o root em vez do seu usuário.
if [ "$EUID" -eq 0 ]; then
	echo "Erro: não rode este script com sudo/root. Use: ./main.sh"
	exit 1
fi

# Garante que os caminhos relativos (./packages/...) funcionem de qualquer lugar
cd "$(dirname "$(readlink -f "$0")")"

sudo -v
# Mantém o sudo ativo durante instalações longas (compilação do python, torch...)
while true; do sudo -n true; sleep 60; kill -0 "$$" || exit; done 2>/dev/null &

#TODO include personal neovim configuration
echo "Começando a configuração..."

PYENV_VENV_NAME="yolo_env"

#=======Utilitários importantes=======:
./packages/utils.sh
./packages/pyenv.sh


docker="n"
read -p "Gostaria de instalar o docker (y/s/n)? " docker
if [[ "$docker" =~ ^[YySs]$ ]]; then
	./packages/docker.sh
fi


vscode="n"
read -p "Gostaria de instalar o vscode (y/s/n)? " vscode
if [[ "$vscode" =~ ^[YySs]$ ]]; then
	./packages/vscode.sh
fi


#=======Ambientes virtuais Python=====:
read -p "Qual a versão do python gostaria de utilizar? (Ex 3.10.20, ENTER = 3.10.20) " python_version
python_version="${python_version:-3.10.20}"

./pyenv_environment/computer_vision_env.sh "$python_version" "$PYENV_VENV_NAME"
#./pyenv_environment/pdi_env.sh


#=======Git / GitHub=====:
# Precisa vir antes dos dotfiles e do cvat, que clonam via SSH (git@github.com)
#TODO
#spread these things apart. Git configuration should not be at the same batch as specific repositories
conf_git="n"
ssh_key_config="n"

read -p "Gostaria de configurar o git para poder clonar no github? (y/n/s): " conf_git
if [[ "$conf_git" =~ ^[YySs]$ ]]; then
	read -p "Nome de usuário do git: " git_user
	read -p "Email do git/github: " git_email
	./github/git_config.sh "$git_user" "$git_email"
	read -p "Gostaria de configurar a chave ssh do github? (y/n/s): " ssh_key_config
fi


if [[ "$ssh_key_config" =~ ^[YySs]$ ]]; then
	./github/ssh-key_cfg.sh "$git_email"
fi


dotfiles="n"
read -p "Gostaria de configurar os dotfiles? (y/n/s): " dotfiles
if [[ "$dotfiles" =~ ^[YySs]$ ]]; then
	./github/dotfiles.sh
fi


conf_cvat="n"
if [[ "$conf_git" =~ ^[YySs]$ ]]; then
	read -p "Gostaria de configurar cvat local? (y/n/s): " conf_cvat
fi


if [[ "$conf_cvat" =~ ^[YySs]$ ]]; then
	./github/cvat_util.sh
fi


conf_zeal="n"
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
	# Só instala/cria o modelo. O tmux_ollama.sh faz "tmux attach" (trava o
	# script) e precisa do modelo opencv-expert já criado; rode-o depois à mão.
	./Ollama/ollama.sh
	echo "Para abrir nvim + ollama no tmux: ./Ollama/tmux_ollama.sh"
fi


rclone="n"
read -p "Gostaria de instalar e configurar o rclone? (y/n/s): " rclone
if [[ "$rclone" =~ ^[YySs]$ ]]; then
	./packages/rclone.sh
fi

echo "Configuração finalizada! Abra um novo terminal (ou faça logoff/login) para aplicar as mudanças."
