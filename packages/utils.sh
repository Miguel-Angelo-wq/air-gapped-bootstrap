sudo apt update

#Utilitários comuns
sudo apt install -y wget gpg apt-transport-https
sudo apt install -y zip unzip xsel xclip curl 
sudo apt install -y tmux htop tree 
sudo apt install -y flameshot tlp 
sudo apt install -y pip
sudo apt install -y smartmontools
#TODO: organize personal level packages
sudo apt install -y redshift

#Camera
sudo apt install -y v4l-utils ffmpeg

#Navegação no terminal
sudo apt install -y sc-im
sudo apt install -y ranger
sudo apt install -y fzf

#Documentação
sudo apt install -y zeal

#Editor de texto
sudo apt install -y neovim
sudo apt install -y luarocks
sudo apt install -y nodejs npm 
sudo apt install -y python3-neovim

#C/C++
sudo apt install -y make ninja-build gdb valgrind clang-format
sudo apt install -y libopencv-dev g++ cmake
sudo apt install -y libgtest-dev clang-tidy

#Ferramentas de Rede
sudo apt install -y net-tools nmap openssh-server sshpass

#Comunicação serial (placas embarcadas)
sudo apt install -y minicom picocom usbutils i2c-tools
