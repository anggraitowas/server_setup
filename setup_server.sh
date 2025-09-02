#!/bin/bash

echo "Setting Timezone to Asia/Jakarta"
sudo timedatectl set-timezone Asia/Jakarta

echo "Updating and Upgrading System"
sudo apt update -y && sudo apt upgrade -y

echo "Installing GIT, Curl, ZIP, Python3, and Python3-pip"
sudo apt install -y git curl zip python3 python3-pip

# Installing Docker
echo "Installing Docker"
# Install dependencies
sudo apt install -y apt-transport-https ca-certificates curl software-properties-common
# Add Docker’s official GPG key
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
# Set up the stable repository
echo "deb [arch=amd64 signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
# Update package index
sudo apt update -y
# Install Docker Engine
sudo apt install -y docker-ce docker-ce-cli containerd.io

# Verify Docker Installation
echo "Verifying Docker Installation"
sudo systemctl start docker
sudo systemctl enable docker
sudo docker --version

# Check Docker Status
sudo systemctl status docker
echo "Setup completed"
