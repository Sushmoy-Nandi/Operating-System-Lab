#!/bin/bash
echo "Load Average: $(uptime | awk -F'load average:' '{ print $2 }')"
