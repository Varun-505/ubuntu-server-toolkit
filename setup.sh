#!/bin/bash

echo "=============================="
echo " Ubuntu Server Setup Toolkit "
echo "=============================="

echo "[1/6] Updating system..."
sudo apt update && sudo apt upgrade -y

echo "[2/6] Installing core tools..."
sudo apt install -y git curl wget vim build-essential

echo "[3/6] Installing Python tools..."
sudo apt install -y python3 python3-pip

echo "[4/6] Installing Docker..."
sudo apt install -y docker.io
sudo systemctl enable docker
sudo systemctl start docker

echo "[5/6] Basic firewall setup..."
sudo ufw allow OpenSSH
sudo ufw enable

echo "[6/6] Cleaning up..."
sudo apt autoremove -y

echo "=================================="
echo " Server setup completed successfully "
echo "=================================="