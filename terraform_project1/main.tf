#To get the latest Amazon linux AMI
data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}

# Upload local SSH public key to AWS
resource "aws_key_pair" "default" {
  key_name   = "${var.instance_name}-key"
  public_key = file(var.ssh_key_path) # reads local public key file
}

# Security group allowing ssh access and HTTP access
resource "aws_security_group" "instance_sg" {
  name        = "${var.instance_name}-sg"
  description = "Allow SSH and HTTP access"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "All outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "${var.instance_name}-sg"
  }
}

data "aws_vpc" "default" {
  default = true
}

# Default subnets in the VPC
data "aws_subnets" "default_subnets" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }

  filter {
    name   = "default-for-az"
    values = ["true"]
  }
}

locals {
  subnet_id = data.aws_subnets.default_subnets.ids[0]
}

# User data script to install Nginx on Amazon Linux 2
data "template_file" "user_data" {
  template = <<-EOF
              #!/bin/bash
              yum update -y
              amazon-linux-extras install -y nginx1
              systemctl enable nginx
              systemctl start nginx
              echo "Hello from Terraform-provisioned EC2" > /usr/share/nginx/html/index.html
              EOF
}

resource "aws_instance" "web" {
  ami                         = data.aws_ami.amazon_linux_2.id
  instance_type               = var.instance_type
  subnet_id                   = local.subnet_id
  key_name                    = aws_key_pair.default.key_name
  security_groups             = []
  user_data                   = data.template_file.user_data.rendered
  vpc_security_group_ids      = [aws_security_group.instance_sg.id]

  associate_public_ip_address = true
  tags = {
    Name = var.instance_name
  }
}