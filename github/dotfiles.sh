# cloning dotfiles repository:
git clone --bare git@github.com:dev3mctech/dotfiles_mctech.git "$HOME/.dotfiles"

# criando uma função em vez de usar uma variável de string:
config_dotfiles() {
    git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME" "$@"
}

# usando a função:
config_dotfiles config --local status.showUntrackedFiles no

# spread files through the filesystem
config_dotfiles checkout

echo "Repositório dotfiles configurado!"
