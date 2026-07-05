#!/bin/bash
echo "=== OS Details ==="
uname -a
if [ -f /etc/os-release ]; then
    cat /etc/os-release | grep "PRETTY_NAME"
fi
