#!/bin/bash
echo "Começando a configuração..."


#=======Ferramentas importantes=======:
./packages/utils.sh
#./packages/pyenv.sh
#./packages/docker.sh
#./packages/vscode.sh


#=======Ambientes vistuais Python=====:
read -p "Qual a versão do python gostaria de utilizar? (Ex 3.10.20)" python_version

./pyenv_environment/computer_vision_env.sh $python_version
#./pyenv_environment/pdi_env.sh

minha_variavel="false"

read -p "Você deseja prosseguir? (y/n/s): " resposta

if [[ "$resposta" =~ ^[YySs]$ ]]; then
    minha_variavel="true"
elif [[ "$resposta" =~ ^[Nn]$ ]]; then
    minha_variavel="false"
else
    echo "Opção inválida. Assumindo 'não'..."
    minha_variavel="false"
fi

echo "-----------------------------------"

if [[ "$minha_variavel" == "true" ]]; then
    echo "Aviso: a variável é TRUE!"
    
else
    echo "Aviso: a variável é FALSE!"
    
fi
