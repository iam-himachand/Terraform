#!/bin/bash
# Update system
sudo apt update -y
sudo apt upgrade -y

# Install Java (Jenkins requirement)
sudo apt install -y openjdk-11-jdk

# Add Jenkins repository and key
wget -q -O - https://pkg.jenkins.io/debian-stable/jenkins.io.key | sudo apt-key add -
sudo sh -c 'echo deb https://pkg.jenkins.io/debian-stable binary/ > /etc/apt/sources.list.d/jenkins.list'

# Update package index
sudo apt update -y

# Install Jenkins
sudo apt install -y jenkins

# Start and enable Jenkins
sudo systemctl start jenkins
sudo systemctl enable jenkins

# Ensure port 8080 is open in firewall (optional if using SG rules)
sudo ufw allow 8080

# Wait a few seconds for Jenkins to generate initial password
sleep 10

# Retrieve initial admin password
JENKINS_PASSWORD=$(sudo cat /var/lib/jenkins/secrets/initialAdminPassword)

# Optional: store password in AWS SSM Parameter Store
# Make sure EC2 instance has IAM role with AmazonSSMManagedInstanceCore
aws ssm put-parameter \
  --name "/jenkins/initial_admin_password" \
  --value "$JENKINS_PASSWORD" \
  --type "SecureString" \
  --overwrite \
  --region us-east-1  # Replace with your AWS region

# Print password to logs (optional)
echo "Jenkins installed. Initial admin password: $JENKINS_PASSWORD"