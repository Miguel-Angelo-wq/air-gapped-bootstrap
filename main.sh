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



