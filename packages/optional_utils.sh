#!/bin/bash

sudo apt update

sudo apt install -y flameshot tlp 
# redshift só funciona em X11 (no Wayland use a "Luz noturna" do sistema)
[ "$XDG_SESSION_TYPE" = "x11" ] && sudo apt install -y redshift
sudo apt install -y sc-im
sudo apt install -y fzf
# wl-clipboard só é útil no Wayland (no X11 usamos xsel/xclip do utils.sh)
[ "$XDG_SESSION_TYPE" = "wayland" ] && sudo apt install -y wl-clipboard

pipx install ytm-player #youtube-music terminal client
