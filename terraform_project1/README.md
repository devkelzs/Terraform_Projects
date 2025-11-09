# Terraform EC2 Simple Project

## Overview
This project demonstrates how to provision a **basic Amazon EC2 instance** using **Terraform** on **AWS**. It focuses on beginner-friendly infrastructure as code (IaC) concepts while providing a fully functional EC2 instance running **Nginx**.  

**Key Features:**
- Deploy an Amazon Linux 2 EC2 instance.
- Automatic installation of Nginx via user-data.
- SSH access using a local SSH key.
- Security group configuration allowing SSH (port 22) and HTTP (port 80).
- Use of Terraform variables, outputs, and modules for reusable, maintainable code.
- Default VPC and subnet usage to simplify networking.

---

## Project Structure

terraform-ec2-simple/
├─ main.tf # Core resources (EC2, Security Group, Key Pair)
├─ provider.tf # Terraform provider configuration (AWS)
├─ variables.tf # Input variables for region, instance type, SSH key
├─ outputs.tf # Outputs to display EC2 instance info
├─ terraform.tfvars # Optional file to override variables locally
├─ .gitignore # Ignore sensitive files and Terraform state


---

## Prerequisites
- [Terraform](https://www.terraform.io/downloads) installed (>= 1.0.0)
- AWS account with proper permissions for EC2, VPC, and Key Pair
- AWS credentials configured via CLI, environment variables, or shared credentials file
- SSH client installed (Linux/Mac: preinstalled, Windows: [PuTTY/WSL])
- Local SSH key (public/private) pair

---

## Setup Instructions

### 1. Clone the repository
```bash
git clone <your-repo-url>
cd terraform-ec2-simple

2. Generate an SSH key (if you don’t have one)
ssh-keygen -t rsa -b 4096 -f ~/.ssh/terraform_ec2_key -C "terraform-ec2" -N ""

3. Configure Terraform variables

Create terraform.tfvars (optional, overrides default values):

aws_region    = "us-east-1"
instance_type = "t3.micro"
ssh_key_path  = "~/.ssh/terraform_ec2_key.pub"
instance_name = "kelly-tf-ec2"

4. Initialize Terraform
terraform init

5. Preview changes
terraform plan -out=tfplan

6. Apply changes
terraform apply "tfplan"


Terraform will create resources.

Outputs displayed:

instance_id

public_ip

public_dns

7. Connect to the EC2 instance
ssh -i ~/.ssh/terraform_ec2_key ec2-user@<public_ip>

8. Verify Nginx

Open a browser and visit:

http://<public_ip>


You should see:

Hello from Terraform-provisioned EC2

Destroy Resources

To remove all created resources:

terraform destroy

Learning Outcomes

After completing this project, you will understand:

Terraform workflow: init, plan, apply, destroy.

Provisioning AWS resources with Terraform.

Using variables, outputs, and data sources.

The difference between resources and data sources.

SSH key management and EC2 connectivity.

Security group configuration.

How Terraform manages state locally.

Notes & Best Practices

Never commit private SSH keys or terraform.tfstate.

For team projects, use remote state (S3 + DynamoDB).

Restrict SSH access to your IP instead of 0.0.0.0/0.

Use Terraform modules for reusable infrastructure in larger projects.

References

Terraform Documentation

AWS EC2 Documentation

Amazon Linux 2 AMI