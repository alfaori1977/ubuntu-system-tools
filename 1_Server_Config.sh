#!/bin/bash

# Define printCyan function
printCyan() {
    echo -e "\033[36m$1\033[0m"
}


printCyan "1. Update your system ..." && sleep 1

sudo apt-get update -y && sudo apt dist-upgrade -y
sudo apt-get autoremove
sudo apt-get autoclean
#Enable automatic updates so you don't have to manually install them.
sudo apt-get install unattended-upgrades
sudo dpkg-reconfigure -plow unattended-upgrades

printCyan "2. Installing fail2ban ..." && sleep 1

sudo apt install -y fail2ban
# Edit a config file that monitors SSH logins.
sudo tee /etc/fail2ban/jail.local > /dev/null << EOF
[sshd]
enabled = true
port = 22
filter = sshd
logpath = /var/log/auth.log
maxretry = 3
EOF
# Optional: whitelisted IP addresses
# ! Whitelisting IP address tip: The ignoreip parameter accepts IP addresses, I>
# ignoreip = <list of whitelisted IP address, your local daily laptop/pc>
# Save/close file.
# Restart fail2ban for settings to take effect.
sudo systemctl restart fail2ban

printCyan "3. Installing and configuring firewall ..." && sleep 1
# By default, deny all incoming and outgoing traffic

sudo apt install -y ufw
sudo ufw default allow outgoing
sudo ufw default deny incoming
sudo ufw allow ssh
sudo ufw enable

# Confirm settings
sudo ufw status numbered

#Installing chrony
printCyan "4. Installing and configuring chrony ..." && sleep 1

#To install chrony, type:
sudo apt-get install chrony -y
# To create the chrony.conf config file, copy and paste the following:
cat > $HOME/chrony.conf << EOF
pool time.google.com       iburst minpoll 1 maxpoll 2 maxsources 3
pool ntp.ubuntu.com        iburst minpoll 1 maxpoll 2 maxsources 3
pool us.pool.ntp.org     iburst minpoll 1 maxpoll 2 maxsources 3

# This directive specify the location of the file containing ID/key pairs for
# NTP authentication.
keyfile /etc/chrony/chrony.keys

# This directive specify the file into which chronyd will store the rate
# information.
driftfile /var/lib/chrony/chrony.drift

# Uncomment the following line to turn logging on.
#log tracking measurements statistics

# Log files location.
logdir /var/log/chrony

# Stop bad estimates upsetting machine clock.
maxupdateskew 5.0

# This directive enables kernel synchronisation (every 11 minutes) of the
# real-time clock. Note that it can’t be used along with the 'rtcfile' directive.
rtcsync

# Step the system clock instead of slewing it if the adjustment is larger than
# one second, but only in the first three clock updates.
makestep 0.1 -1
EOF

#Move the file to /etc/chrony/chrony.conf
sudo mv $HOME/chrony.conf /etc/chrony/chrony.conf
#Restart chrony in order for config change to take effect.
sudo systemctl restart chronyd.service

printCyan "5. Installing  htop ..." && sleep 1

sudo apt-get install htop

echo "Server setup is done." && sleep 1
echo "Now you can logout (exit) and login again using:" && sleep 1
printCyan "ssh $USERNAME@$(wget -qO- eth0.me)" && sleep 1

#Reboot your system to enable the upgrades.

printCyan "Rebboting the systmem .. TE ECHO! ADIOS!..." && sleep 1

sudo reboot

