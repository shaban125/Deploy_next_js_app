#!/bin/bash
set -e

# Update and install required packages
sudo apt update -y
sudo apt upgrade -y
sudo apt install -y curl wget unzip git build-essential

# Install Node.js (LTS)
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs

# Install PM2 globally
sudo npm install -g pm2

# Create a directory for GitHub runner
cd $HOME
mkdir -p actions-runner && cd actions-runner

# Download latest runner (Linux x64)
curl -o actions-runner.tar.gz -L https://github.com/actions/runner/releases/latest/download/actions-runner-linux-x64-2.317.0.tar.gz
tar xzf ./actions-runner.tar.gz

echo "✅ Runner files downloaded. Now register manually with GitHub:"
echo "👉 Go to your GitHub repo > Settings > Actions > Runners > New self-hosted runner"
echo "👉 Copy the registration command and paste it here to register"
