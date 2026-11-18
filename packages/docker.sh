#!/bin/bash

echo "Começando instalação do docker..."
# 1. Remova versões antigas ou conflitantes (caso existam)
sudo apt-get remove -y docker docker-engine docker.io containerd runc

# 2. Instale os pacotes necessários para o apt usar repositórios via HTTPS
sudo apt-get update
sudo apt-get install -y ca-certificates curl gnupg

# 3. Adicione a chave GPG oficial do Docker
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

# 4. Adicione o repositório oficial do Docker
# Nota: O uso de UBUNTU_CODENAME garante que o repositório correto seja puxado em sistemas derivados como o Linux Mint
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo ${UBUNTU_CODENAME:-$VERSION_CODENAME}) stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# 5. Atualize o apt novamente e instale o Docker Engine e seus plugins
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "Instalação do Docker Finalizada!"

echo "configurando o sudo..."

# 1. Crie o grupo docker (o pacote docker-ce normalmente já cria)
getent group docker >/dev/null || sudo groupadd docker

# 2. Adicione o seu usuário atual ao grupo docker
sudo usermod -aG docker $USER

# 3. As alterações do grupo só valem após logoff/login.
# NÃO usar "newgrp docker" aqui: ele abre um novo shell interativo e
# trava a execução do script (o main.sh nunca continuava).
echo "Faça logoff/login para usar o docker sem sudo."


echo "Versão do docker..."
sudo docker --version
sudo docker compose version

echo "Testando docker..."
sudo docker run hello-world





