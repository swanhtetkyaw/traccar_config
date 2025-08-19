#!/usr/bin/env bash

export DOMAIN=`hostname`.doesoh.com

read -p "Setup virtual host for $DOMAIN? " -n 1 -r
echo    # (optional) move to a new line
if [[ ! $REPLY =~ ^[Yy]$ ]]
then
    # handle exits from shell or function but don't exit interactive shell
    [[ "$0" = "$BASH_SOURCE" ]] && exit 1 || return 1
fi

#setup virtual host
sudo cp vhost.conf /etc/apache2/sites-available/$DOMAIN.conf
sudo replace "DOMAIN" $DOMAIN -- /etc/apache2/sites-available/$DOMAIN.conf
sudo a2ensite $DOMAIN.conf
sudo a2dissite 000-default.conf
sudo systemctl reload apache2

#setup ssl
sudo apt-get install software-properties-common
sudo add-apt-repository ppa:certbot/certbot
sudo apt-get update
sudo apt-get install python-certbot-apache
sudo certbot --apache --no-redirect --non-interactive  --agree-tos  --domains $DOMAIN