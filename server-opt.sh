#!/usr/bin/env bash
# Optimized server after setup.

#create swapfile
echo "Creating swap file with 2G\n"
sudo fallocate -l 4G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
sudo cp /etc/fstab /etc/fstab.bak
echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab

echo "Setting up firewall\n"

sudo ufw allow 'Apache'

## firewall setup for gps devices
sudo ufw allow 5023
sudo ufw allow 5015
sudo ufw allow 5022
sudo ufw allow 5013
sudo ufw allow 8082
sudo ufw allow 5072
sudo ufw allow 5053
sudo ufw allow 5093
