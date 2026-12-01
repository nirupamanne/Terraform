
#!/bin/bash

component=$1
environment=$2
app_version=$3

# Install Ansible and Git
dnf install ansible git -y

# Move to ec2-user home directory
cd /home/ec2-user

# Clone your complete Terraform repository
if [ ! -d Terraform/.git ]; then
    git clone https://github.com/nirupamanne/Terraform.git
fi

# Navigate to the Terraform repository
cd /home/ec2-user/Terraform

# Pull the latest code
git pull origin main

# Navigate to RoboShop Ansible directory
cd terraform-roboshop-project/roboshop-infra-dev/roboshop-ansible-v3

# Execute Ansible playbook
ansible-playbook -e component=$component -e env=$environment -e app_version=$app_version main.yaml
