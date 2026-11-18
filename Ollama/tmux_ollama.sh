#!/bin/bash

# Nome da sessão
SESSION="cv_airgapped"

# Verifica se a sessão já existe
tmux has-session -t $SESSION 2>/dev/null

if [ $? != 0 ]; then
  # Cria uma nova sessão em background
  tmux new-session -d -s $SESSION -n "codigo"

  # Inicia o Neovim no painel principal
  tmux send-keys -t $SESSION "nvim ." C-m

  # Divide a janela horizontalmente (lado a lado)
  tmux split-window -h -t $SESSION

  # Redimensiona o painel da IA para ocupar menos espaço (ex: 30% da tela)
  tmux resize-pane -t $SESSION -R 20 

  # Inicia o modelo no painel da direita
  tmux send-keys -t $SESSION "ollama run opencv-expert" C-m

  # Retorna o foco para o painel da esquerda (Neovim)
  tmux select-pane -t $SESSION -L
fi

# Anexa à sessão (ou troca para ela, se já estiver dentro do tmux)
if [ -n "$TMUX" ]; then
  tmux switch-client -t $SESSION
else
  tmux attach-session -t $SESSION
fi
