#!/bin/bash
interface="eth0"
echo "Monitoring traffic on interface $interface (Press CTRL+C to stop)..."
sar -n DEV 1 | grep "$interface"
