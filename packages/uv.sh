#!/bin/bash

echo "Instalando gerenciador de pacotes python uv"
curl -LsSf https://astral.sh/uv/install.sh | sh

"$HOME/.local/bin/uv" --version
