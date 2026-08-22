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

# 3. Criação do Modelfile local
echo "[3/5] Gerando o Modelfile do especialista em PDI..."
cat << 'EOF' > Modelfile.cv
FROM qwen2.5-coder:7b
PARAMETER temperature 0.2
SYSTEM """
Você é um engenheiro especialista em Visão Computacional. 
Sua especialidade absoluta é a biblioteca opencv-python (cv2) e otimização de arrays com numpy.
Forneça soluções diretas, sem introduções longas. 
Escreva código Python otimizado para performance. Quando relevante, sugira abordagens vetorizadas ao invés de loops.
Assuma que o usuário tem conhecimentos avançados em arquiteturas de IA e PDI.
"""
EOF

# 4. Download do Modelo Base
echo "[4/5] Baixando os pesos do modelo (Isso pode demorar dependendo da internet)..."
ollama pull qwen2.5-coder:7b

# 5. Criação do Modelo Especialista
echo "[5/5] Construindo o modelo 'opencv-expert'..."
ollama create opencv-expert -f Modelfile.cv

# Limpeza
rm Modelfile.cv

echo "========================================================"
echo "Setup Concluído!"
echo "O Ollama está rodando no systemd e o modelo está cacheado."
echo ""
echo "Para testar, execute:"
echo "ollama run opencv-expert"
echo "========================================================"
