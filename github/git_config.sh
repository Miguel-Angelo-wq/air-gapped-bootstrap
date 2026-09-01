USERNAME=$1
EMAIL=$2


if [ -z "$1" ]; then
    echo "Erro: Você deve passar o nome de usuário do github que deseja configurar como parâmetro."
    echo "Uso: $0 <versao_do_python> <venv_name>"
    echo "Exemplo: $0 3.10.13 yolo_env"
    exit 1
fi


if [ -z "$2" ]; then
    echo "Erro: Você deve passar o email vinculado ao nome de usuário do github como parâmetro."
    echo "Uso: $0 <username> <email>"
    echo "Exemplo: $0 3.10.13 yolo_env"
    exit 1
fi




git config --global user.name $USERNAME
git config --global user.email $EMAIL
