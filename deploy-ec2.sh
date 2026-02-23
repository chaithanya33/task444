#!/bin/bash

# EC2 Amazon Linux 2023 Deployment Script

echo "Installing Docker..."
sudo yum update -y
sudo yum install -y docker
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -a -G docker ec2-user

echo "Installing Docker Compose..."
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

echo "Cloning repository..."
# git clone <your-repo-url> /home/ec2-user/app
# cd /home/ec2-user/app

echo "Setting up environment..."
cp .env.example backend/.env
cd backend && php artisan key:generate && cd ..

echo "Building and starting containers..."
docker-compose up -d --build

echo "Deployment complete!"
echo "React app: http://$(curl -s http://169.254.169.254/latest/meta-data/public-ipv4)"
echo "Laravel API: http://$(curl -s http://169.254.169.254/latest/meta-data/public-ipv4)/api"
