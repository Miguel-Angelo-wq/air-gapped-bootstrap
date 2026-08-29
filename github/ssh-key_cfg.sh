EMAIL=$1


if [ -z "$1" ]; then
    echo "Erro: Você deve passar um email para geração da chave como parâmetro."
    echo "Uso: $0 <email> "
    echo "Exemplo: $0 dev3@mct4.com.br"
    exit 1
fi


ssh-keygen -t ed25519 -C $EMAIL

# Inicia o ssh-agent em segundo plano
eval "$(ssh-agent -s)"

# Adiciona a sua chave privada ao agente
ssh-add ~/.ssh/id_ed25519

echo "===================="
echo "ATENÇÃO!!"
echo "Copie essa chave pública e adicione no github"
echo "===================="
cat ~/.ssh/id_ed25519.pub
read -p "Após executar essa tarefa, pressione [ENTER] para prosseguir" __
