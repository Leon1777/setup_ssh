#!/bin/bash

sudo apt update && sudo apt install openssh-server

sudo systemctl start ssh
sudo systemctl enable ssh

sudo systemctl status ssh

echo "Your IP addresses:"
ip addr show | grep -E "inet [0-9]" | grep -v "127.0.0.1"

echo "SSH setup complete!"
