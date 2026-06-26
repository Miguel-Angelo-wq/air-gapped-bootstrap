EMAIL=$1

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
