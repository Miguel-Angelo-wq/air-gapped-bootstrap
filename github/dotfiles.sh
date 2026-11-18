#!/bin/bash

# cloning dotfiles repository:
set -e

if [ -d "$HOME/.dotfiles" ]; then
    echo "~/.dotfiles já existe. Pulando clone."
else
    git clone --bare git@github.com:dev3mctech/dotfiles_mctech.git "$HOME/.dotfiles"
fi

# criando uma função em vez de usar uma variável de string:
config_dotfiles() {
    git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME" "$@"
}

# usando a função:
config_dotfiles config --local status.showUntrackedFiles no

# spread files through the filesystem
# Se já existirem arquivos com o mesmo nome (ex: ~/.bashrc), faz backup antes
if ! config_dotfiles checkout 2>/dev/null; then
    BACKUP="$HOME/.dotfiles-backup-$(date +%Y%m%d%H%M%S)"
    echo "Arquivos conflitantes encontrados. Movendo para $BACKUP"
    config_dotfiles checkout 2>&1 | grep -E '^\s+' | awk '{print $1}' | while read -r f; do
        mkdir -p "$BACKUP/$(dirname "$f")"
        mv "$HOME/$f" "$BACKUP/$f"
    done
    config_dotfiles checkout
fi

echo "Repositório dotfiles configurado!"
