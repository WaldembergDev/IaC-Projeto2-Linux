#!/bin/bash
# atualizando servidor
apt update -y
apt upgrade -y

# instalando apache
apt install apache2 -y

# iniciando o sistema
systemctl start apache2

# liberando permissão no firewall
ufw allow "Apache"

# instalando o aplicativo unzip
apt install unzip -y

# baixando a aplicação no endereço /tmp
cd /tmp
wget https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip

# descompactando o arquivo baixado
unzip main.zip

# movendo arquivo baixado para diretório padrão do apache
cp -r linux-site-dio-main/* /var/www/html
