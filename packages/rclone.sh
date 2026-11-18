#!/bin/bash

# O instalador oficial já baixa o binário, instala em /usr/bin e instala a man page.
# Ele retorna código 3 quando a versão mais recente já está instalada (não é erro).
sudo -v
curl -fsSL https://rclone.org/install.sh | sudo bash
status=${PIPESTATUS[1]}

if [ "$status" -ne 0 ] && [ "$status" -ne 3 ]; then
    echo "Falha na instalação do rclone (código $status)."
    exit "$status"
fi

rclone version

#rclone configuration
#rclone config
