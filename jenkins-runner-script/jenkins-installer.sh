#!/bin/bash

sudo apt-get update
yes | sudo apt install openjdk-17-jdk-headless

echo "Waiting for 30 seconds before installing the jenkins package..."
sleep 30

wget -q -O - https://pkg.jenkins.io/debian/jenkins.io.key | sudo apt-key add -
echo "deb https://pkg.jenkins.io/debian-stable binary/" | sudo tee /etc/apt/sources.list.d/jenkins.list

sudo apt-get update

sudo apt-get install jenkins -y
sudo systemctl enable jenkins
sudo systemctl start jenkins

echo "Waiting for 30 seconds before installing the Terraform..."

#intalling Terraform

wget https://releases.hashicorp.com/terraform/1.6.5/terraform_1.6.5_linux_amd64.zip
sudo apt install unzip -y
unzip terraform_1.6.5_linux_amd64.zip
sudo mv terraform /usr/local/bin/
sudo chmod +x /usr/local/bin/terraform
