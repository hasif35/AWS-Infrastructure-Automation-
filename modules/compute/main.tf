# Latest Amazon Linux 2023 AMI

data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

# Security Group

resource "aws_security_group" "web" {
  name        = "${var.environment}-web-sg"
  description = "Allow HTTP traffic"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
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
    Name = "${var.environment}-web-sg"
  }
}

# IAM Role

resource "aws_iam_role" "ec2" {
  name = "${var.environment}-ec2-role-project3"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Service = "ec2.amazonaws.com"
      }

      Action = "sts:AssumeRole"
    }]
  })
}

# IAM Instance Profile

resource "aws_iam_instance_profile" "ec2" {
  name = "${var.environment}-ec2-profile-project3"
  role = aws_iam_role.ec2.name
}

# EC2 Instance

resource "aws_instance" "web" {
  ami                    = var.ami_id != "" ? var.ami_id : data.aws_ssm_parameter.al2023.value
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.web.id]
  iam_instance_profile   = aws_iam_instance_profile.ec2.name

  user_data_replace_on_change = true

  user_data = <<-EOF
    #!/bin/bash
    set -e

    # Install Apache Web Server
    dnf install -y httpd

    # Create custom landing page
    cat > /var/www/html/index.html <<'HTML'
    <!DOCTYPE html>
    <html>
    <head>
      <title>Terraform Project 03</title>
    </head>

    <body style="background-color:#f0f4f8; text-align:center; font-family:Arial; padding-top:100px;">

      <h1 style="color:#232f3e;">
        AWS Terraform Project 03
      </h1>

      <h2 style="color:green;">
        Deployment Successful!
      </h2>

      <p>EC2 Web Server is running successfully.</p>

      <p>Infrastructure provisioned using Terraform.</p>

      <p>Web Server: Apache HTTPD</p>

      <p>Environment: ${var.environment}</p>

      <p>Deployment: Terraform User Data</p>

    </body>
    </html>
    HTML

    # Start Apache Web Server
    systemctl enable --now httpd

  EOF

  tags = {
    Name = "${var.environment}-web-server"
  }
}

# Elastic IP

resource "aws_eip" "web" {
  domain   = "vpc"
  instance = aws_instance.web.id

  tags = {
    Name = "${var.environment}-web-eip"
  }
}
