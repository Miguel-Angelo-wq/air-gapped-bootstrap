ssh-keygen -t ed25519 -C "seu_email@exemplo.com"

# Inicia o ssh-agent em segundo plano
eval "$(ssh-agent -s)"

# Adiciona a sua chave privada ao agente
ssh-add ~/.ssh/id_ed25519


cat ~/.ssh/id_ed25519.pub
sleep 20
