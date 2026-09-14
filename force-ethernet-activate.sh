#!/bin/bash

IFACE=${1:-"eno1"}

sudo ip link set $IFACE down
sleep 2
sudo modprobe -r igc
sleep 3
sudo modprobe igc
sleep 2
sudo ip link set $IFACE up
sudo systemctl restart NetworkManager
sleep 2
nmcli device connect $IFACE
