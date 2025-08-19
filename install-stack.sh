#!/usr/bin/env bash

TRACCAR_VERSION=4.2

echo "Installing java"
sudo add-apt-repository ppa:webupd8team/java
sudo apt-get update
sudo apt-get install oracle-java8-installer
sudo apt-get install oracle-java8-set-default


echo "Installing Apache"
sudo apt update
sudo apt install apache2
sudo ufw allow 'Apache'
sudo systemctl restart apache2

#setup reverse proxy
sudo a2enmod ssl
sudo a2enmod proxy
sudo a2enmod proxy_balancer
sudo a2enmod proxy_http
sudo a2enmod proxy_wstunnel

# disable git repo exposing public by adding
# RedirectMatch 404 /\.git
# After the line
# Timeout 300
sudo sed -i '/Timeout 300/a RedirectMatch 404 /\.git' /etc/apache2/apache2.conf

echo "Installing MySQL"
sudo apt-get install mysql-server
echo "Securing MySQL"
mysql -sfu root < ./mysql-secure.sql

echo "Installing traccar"
cd /opt
url="https://github.com/traccar/traccar/releases/download/v$TRACCAR_VERSION/traccar-linux-64-$TRACCAR_VERSION.zip"
sudo wget $url -O /opt/
sudo unzip traccar-linux-64-$TRACCAR_VERSION.zip
sudo ./traccar.run

