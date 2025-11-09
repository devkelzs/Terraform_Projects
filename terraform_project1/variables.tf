variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
}

variable "instance_type" {
  description = "The type of AWS EC2 instance to deploy"
  type        = string
}

variable "ssh_key_path" {
  description = "Path to the SSH key for accessing EC2 instances"
  type        = string
  sensitive   = true
}

variable "instance_name" {
  description = "Name tag for the EC2 instance"
  type        = string
}
