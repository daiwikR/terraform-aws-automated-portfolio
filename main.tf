# DATA SOURCE: Find the latest Amazon Linux 2 AMI
data "aws_ami" "latest_amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# RESOURCE: Security Group
resource "aws_security_group" "web_sg" {
  name        = "web-server-sg"
  description = "Allow HTTP and SSH inbound traffic"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "WebServerSecurityGroup"
  }
}

# RESOURCE: EC2 Instance
resource "aws_instance" "web_server" {
  ami           = data.aws_ami.latest_amazon_linux.id
  instance_type = "t3.micro" # Using the Free Tier eligible t3.micro

  vpc_security_group_ids = [aws_security_group.web_sg.id]

  
 # --- FINAL SCRIPT WITH CORRECT PATH ---
  # This version accounts for the 'dist' folder in the source repository.
  user_data = <<-EOF
              #!/bin/bash -xe
              
              # Install required software
              yum update -y
              yum install -y httpd git
              
              # Start and enable the Apache service
              systemctl start httpd
              systemctl enable httpd
              
              # --- DEPLOYMENT STEPS ---
              # 1. Clone the repository directly into the web root
              git clone https://github.com/StartBootstrap/startbootstrap-freelancer.git /var/www/html
              
              # 2. !! --- THE FIX IS HERE --- !!
              #    Move the contents from the 'dist' subfolder to the main web root
              mv /var/www/html/dist/* /var/www/html/
              
              # --- PERMISSIONS & SELINUX ---
              chown -R apache:apache /var/www/html/
              restorecon -R /var/www/html
              
              # Restart Apache to apply all changes
              systemctl restart httpd
              EOF
  tags = {
    Name = "My-IaC-Portfolio-Server"
  }
}