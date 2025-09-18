# Automated AWS Portfolio Deployment with Terraform

This project uses Infrastructure as Code (IaC) to automatically provision a secure AWS EC2 instance and deploy a live, public-facing portfolio website. It demonstrates a complete, automated workflow for cloud infrastructure management and application deployment.

## Project Overview & Key Concepts

The Terraform configuration executes the following:
- **Provisions Core Infrastructure**: Launches a `t3.micro` EC2 instance using the latest Amazon Linux 2 AMI.
- **Configures Networking**: Establishes a VPC Security Group to act as a stateful firewall, allowing public web traffic (HTTP) while restricting other access.
- **Automates Deployment**: Utilizes a `user_data` shell script that runs on the instance's first boot to perform all setup and deployment tasks without manual intervention.
- **Demonstrates Problem-Solving**: The final script successfully resolves a multi-step, real-world deployment challenge involving file paths, permissions, and SELinux security contexts.

### Final Deployment Script (`user_data`)
```bash
#!/bin/bash -xe

# Install required software
yum update -y
yum install -y httpd git

# Start and enable the Apache service
systemctl start httpd
systemctl enable httpd

# --- DEPLOYMENT STEPS ---
# 1. Clone the website repository into a temporary directory
git clone [https://github.com/StartBootstrap/startbootstrap-freelancer.git](https://github.com/StartBootstrap/startbootstrap-freelancer.git) /tmp/website

# 2. Clean out the default Apache web root directory
rm -rf /var/w ww/html/*

# 3. Move the website files from the 'dist' subfolder into the web root
mv /tmp/website/dist/* /var/www/html/

# --- PERMISSIONS & SELINUX FIX ---
chown -R apache:apache /var/www/html/
restorecon -R /var/www/html

# Restart Apache to apply all changes
systemctl restart httpd

```
## Technologies Used
IaC: Terraform

Cloud: AWS (EC2, VPC Security Groups)

Operating System: Amazon Linux 2

Scripting: Shell Scripting

Web Server: Apache

Version Control: Git

## How to Run This Project
### Prerequisites
An AWS Account

Terraform installed

AWS CLI installed and configured (aws configure)

### Steps
Clone this repository:

```bash

git clone [https://github.com/YOUR_USERNAME/terraform-aws-automated-portfolio.git](https://github.com/YOUR_USERNAME/terraform-aws-automated-portfolio.git)
cd terraform-aws-automated-portfolio
#Initialize Terraform:

terraform init
#Deploy the infrastructure:


terraform apply
#Enter yes when prompted. The public IP will be displayed as an output.
```

### Clean up resources:
```bash
terraform destroy
```
