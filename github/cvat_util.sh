
git clone --recurse-submodules git@github.com:dev3mctech/CVAT_Training_and_Auto_Label.git ~/Documents/

# Navegar até a pasta do projeto
cd ~/Documents/Projects/CVAT_Train_pipeline/cvat

# Definir o host local (obrigatório toda vez antes de subir)
export CVAT_HOST=localhost

# Iniciar os containers em segundo plano
docker compose up -d

cd -

echo "Repositório cvat_util clonado e container rodando!"
