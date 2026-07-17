#cloning dotfiles repository:
git clone --bare git@github.com:dev3mctech/dotfiles_mctech.git $HOME/.dotfiles

#temporary alias:
CONFIG_DOTFILES='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
$CONFIG_DOTFILES config --local status.showUntrackedFiles no

#spread files through the filesystem
$CONFIG_DOTFILES checkout

echo "Repositório dotfiles configurado!"
