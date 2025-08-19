#!/usr/bin/env bash

adduser --disabled-password --gecos "" $1
usermod -aG sudo $1
./setkey.sh $1
echo "$1:bandula" | chpasswd

# Lock user
# sudo usermod -L -e 1 zawye
# Unlock user
# sudo usermod -U -e "" zawye
# Delete user
# sudo deluser --remove-home kwarn
