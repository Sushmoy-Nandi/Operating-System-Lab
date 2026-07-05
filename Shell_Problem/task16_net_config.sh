#!/bin/bash
interface="eth0"
ip="192.168.1.50/24"
gateway="192.168.1.1"
sudo ip addr add "$ip" dev "$interface"
sudo ip link set "$interface" up
sudo ip route add default via "$gateway"
echo "Network configuration configured for $interface."
