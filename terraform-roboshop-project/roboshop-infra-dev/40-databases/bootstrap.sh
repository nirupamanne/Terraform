# #!/bin/bash
# component=$1
# environment=$2
# dnf install ansible -y
# cd /home/ec2-user
# if [ ! -d roboshop-ansible-v3/.git ]; then
#     git clone https://github.com/daws-92s/roboshop-ansible-v3.git
# fi
# cd /home/ec2-user/roboshop-ansible-v3
# git pull origin main
# ansible-playbook -e component=$component -e env=$environment main.yaml
#git clone https://github.com/daws-92s/roboshop-ansible-v3.git
# cd roboshop-ansible-v3
# git sparse-checkout set terraform-roboshop-project/roboshop-infra-dev/roboshop-ansible-v3

# cd terraform-roboshop-project/roboshop-infra-dev/roboshop-ansible-v3
# git pull # when you are running for 2nd time, if there is any change in repo we can pull the changes
# ansible-playbook -e component=$component -e env=$environment main.yaml



#!/bin/bash

component=$1
environment=$2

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
ansible-playbook -e component=$component -e env=$environment main.yaml

