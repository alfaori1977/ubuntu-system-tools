#!/bin/bash

# Define printCyan function
printCyan() {
    echo -e "\033[36m$1\033[0m"
}

printCyan "1. Creating new user. Check the ports you want to be exposed..." && sleep 1

read -p "Enter new system username (default - admin) : " USERNAME
read -p "Enter space separated ports you want to expose for firewall (default - 22 13000/tcp 12000/udp 30303): " PORTS 

USERNAME=${USERNAME:-'admin'}
PORTS=${PORTS:-'22 13000/tcp 12000/udp 30303'}

printCyan "1. Creating new user: \"$USERNAME\"  ..." && sleep 1

sudo adduser $USERNAME 
usermod -aG sudo $USERNAME
usermod -aG systemd-journal $USERNAME

printCyan "2. Configuring firewall ..." && sleep 1

sudo ufw allow ssh
for port in ${PORTS// / }
do
    sudo ufw allow $port
done
sudo ufw enable
# Confirm settings
sudo ufw status numbered

echo "Server setup is done." && sleep 1
echo "Now you can logout (exit) and login again using:" && sleep 1
printCyan "ssh $USERNAME@$(wget -qO- eth0.me)" && sleep 1

