#!/bin/bash
set -e

echo "Starting BitBank services..."

systemctl daemon-reload
systemctl enable bitbank
systemctl restart bitbank

systemctl restart nginx

echo "BitBank services started."