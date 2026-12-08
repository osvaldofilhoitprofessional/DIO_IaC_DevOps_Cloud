#!/bin/bash

set -e

echo "Instalando o Apache2 Web Server..."

# Verifica se está executando como root
if [ "$(id -u)" -ne 0 ]
then
    exec sudo "$0" "$@"
fi

echo "Executando como root..."

echo "Atualizando repositórios e instalando dependências..."

#Atualização dos repositórios e instalação do Apache2, unzip e wget
apt update
apt install apache2 unzip wget -y

# Define o diretório temporário
cd /tmp

echo "Baixando arquivos do repositório Git..."

if wget -O main.zip \
    https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip
then
    echo "Download concluído com sucesso!"

    echo "Descompactando arquivos..."

    unzip -o main.zip -d /tmp

    echo "Copiando arquivos para o Apache..."

    cp -a /tmp/linux-site-dio-main/. /var/www/html/

    echo "Reiniciando Apache2..."

    systemctl enable --now apache2
    systemctl restart apache2

    echo "Instalação concluída!"
    echo "Acesse: http://localhost"

else
    echo "Falha no download do repositório Git!"
    exit 1
fi
