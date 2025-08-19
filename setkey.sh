vs#!/usr/bin/env bash

mkdir -p /home/$1/.ssh && chmod 700 /home/$1/.ssh
wget https://storage.googleapis.com/zaykwet-asset/public-keys/$1/id_rsa.pub -O /home/$1/.ssh/authorized_keys
chmod 644 /home/$1/.ssh/authorized_keys
chown -R $1:$1 /home/$1/
