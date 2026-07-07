#cloning dotfiles repository:
git clone --bare git@github.com:dev3mctech/dotfiles_mctech.git $HOME/.dotfiles

#temporary alias:
alias config='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
config config --local status.showUntrackedFiles no

#spread files through the filesystem
config checkout

echo "Repositório dotfiles configurado!"
