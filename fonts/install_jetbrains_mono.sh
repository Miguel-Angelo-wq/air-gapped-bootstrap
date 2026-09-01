# Cria o diretório de fontes local, caso não exista
mkdir -p ~/.local/share/fonts

# Baixa a fonte (exemplo com a JetBrainsMono Nerd Font)
wget https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip

# Descompacta na pasta de fontes
unzip JetBrainsMono.zip -d ~/.local/share/fonts

# Atualiza o cache de fontes do sistema
fc-cache -fv

# Limpa o arquivo zip baixado
rm JetBrainsMono.zip

echo "Fonte baixada com sucesso! Selecione a fonte correta na confgiguração do seu terminal."
