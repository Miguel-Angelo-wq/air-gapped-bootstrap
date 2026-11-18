#!/bin/bash

# Encerra o script imediatamente se houver qualquer erro
set -e

echo "========================================================"
echo "Iniciando instalação e configuração do Ollama..."
echo "========================================================"

# 1. Instalação do Binário do Ollama
if ! command -v ollama &> /dev/null; then
    echo "[1/5] Ollama não encontrado. Baixando e instalando..."
    curl -fsSL https://ollama.com/install.sh | sh
else
    echo "[1/5] Ollama já está instalado. Pulando instalação."
fi

# 2. Configuração do Systemd (Automatizada)
echo "[2/5] Configurando o daemon do systemd para uso contínuo..."

# Cria o diretório de drop-in para sobrescrever configurações sem tocar no arquivo original
sudo mkdir -p /etc/systemd/system/ollama.service.d

# Injeta as variáveis de ambiente necessárias
echo "[Service]
# Permite acesso externo (se você for acessar via SSH/outra máquina na rede isolada)
Environment=\"OLLAMA_HOST=0.0.0.0:11434\"" | sudo tee /etc/systemd/system/ollama.service.d/override.conf > /dev/null

#echo "[Service]
## Mantém o modelo sempre na RAM/VRAM para respostas instantâneas no editor
#Environment=\"OLLAMA_KEEP_ALIVE=-1\"" | sudo tee /etc/systemd/system/ollama.service.d/override.conf > /dev/null

# Recarrega o systemd e reinicia o serviço do Ollama
sudo systemctl daemon-reload
sudo systemctl restart ollama

echo "Aguardando o daemon inicializar..."
sleep 5

# 3. Modelfile do especialista em PDI (fica versionado em Ollama/Modelfile.cv)
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
MODELFILE="$SCRIPT_DIR/Modelfile.cv"
echo "[3/5] Usando o Modelfile $MODELFILE..."
if [ ! -f "$MODELFILE" ]; then
    echo "Erro: $MODELFILE não encontrado."
    exit 1
fi

# 4. Download do Modelo Base
echo "[4/5] Baixando os pesos do modelo (Isso pode demorar dependendo da internet)..."
ollama pull "$(awk '/^FROM/ {print $2}' "$MODELFILE")"

# 5. Criação do Modelo Especialista
echo "[5/5] Construindo o modelo 'opencv-expert'..."
ollama create opencv-expert -f "$MODELFILE"

echo "========================================================"
echo "Setup Concluído!"
echo "O Ollama está rodando no systemd e o modelo está cacheado."
echo ""
echo "Para testar, execute:"
echo "ollama run opencv-expert"
echo "========================================================"
