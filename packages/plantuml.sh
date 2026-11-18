#!/bin/bash

#==========instalação do java============
MIN_JAVA_VERSION=11

if command -v java &> /dev/null; then
    JAVA_VERSION=$(java -version 2>&1 | awk -F '"' '/version/ {print $2}' | awk -F '.' '{if ($1 == 1) print $2; else print $1}')
    
    echo "Versão do Java detectada: $JAVA_VERSION"
else
    JAVA_VERSION=0
    echo "Java não foi encontrado no sistema."
fi

if [ "$JAVA_VERSION" -ge "$MIN_JAVA_VERSION" ]; then
    echo "Status: Java $JAVA_VERSION é compatível (>= $MIN_JAVA_VERSION)."
    
    java -version
else
    echo "Status: Java ausente ou antigo (< $MIN_JAVA_VERSION). Instalando Java 17..."

    sudo apt update && sudo apt install -y openjdk-17-jre
    
    command -v java &> /dev/null && echo "Instalação concluída com sucesso!" || echo "Falha na instalação."
fi

#============Graphviz====================
sudo apt install -y graphviz
#========================================

wget https://github.com/plantuml/plantuml/releases/download/v1.2026.8/plantuml-1.2026.8.jar 

mkdir -p ~/.local/bin
mv plantuml-1.2026.8.jar ~/.local/bin/plantuml.jar

# Cria o comando "plantuml" que chama o .jar
cat > ~/.local/bin/plantuml << 'EOF'
#!/bin/bash
exec java -jar "$HOME/.local/bin/plantuml.jar" "$@"
EOF
chmod +x ~/.local/bin/plantuml

echo "PlantUML instalado. Teste com: plantuml -version"










