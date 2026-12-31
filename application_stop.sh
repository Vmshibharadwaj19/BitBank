#!/bin/bash
set -e

echo "Stopping BitBank backend..."

if systemctl is-active --quiet bitbank; then
    systemctl stop bitbank
    echo "BitBank stopped."
else
    echo "BitBank is not currently running."
fi