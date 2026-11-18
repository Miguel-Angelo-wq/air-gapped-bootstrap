#!/bin/bash

EMAIL=$1


if [ -z "$1" ]; then
    echo "Erro: Você deve passar um email para geração da chave como parâmetro."
    echo "Uso: $0 <email> "
    echo "Exemplo: $0 dev3@mct4.com.br"
    exit 1
fi


if [ -f ~/.ssh/id_ed25519 ]; then
    echo "Chave ~/.ssh/id_ed25519 já existe. Reutilizando."
else
    ssh-keygen -t ed25519 -C "$EMAIL" -f ~/.ssh/id_ed25519
fi

# Obs: não iniciamos ssh-agent aqui; um agente iniciado dentro do script
# morre para os outros processos. O ssh já usa ~/.ssh/id_ed25519 por padrão.

# Adiciona o github aos known_hosts para o primeiro clone não perguntar
mkdir -p ~/.ssh
ssh-keygen -F github.com >/dev/null 2>&1 || ssh-keyscan -t ed25519 github.com >> ~/.ssh/known_hosts 2>/dev/null

echo "===================="
echo "ATENÇÃO!!"
echo "Copie essa chave pública e adicione no github"
echo "===================="
cat ~/.ssh/id_ed25519.pub
read -p "Após executar essa tarefa, pressione [ENTER] para prosseguir" __

# Testa a autenticação (o github sempre retorna código 1, mesmo com sucesso)
ssh -T git@github.com || true
