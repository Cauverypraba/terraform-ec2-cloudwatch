# Terraform AWS EC2 CloudWatch Demo

## Project Overview
This project demonstrates how to use Terraform to automate the provisioning of an AWS EC2 instance with CloudWatch monitoring. It is designed as a practical example for learning or demo purposes, and includes the following key components:

- **VPC and Networking:**
  - Creates a new Virtual Private Cloud (VPC) with a public subnet, internet gateway, and route table for public internet access.
- **IAM Roles and Instance Profile:**
  - Sets up an IAM role and instance profile to allow the EC2 instance to interact with AWS CloudWatch for monitoring.
- **EC2 Instance:**
  - Launches a Free Tier-eligible EC2 instance (Amazon Linux 2, t2.micro by default) in the public subnet, with the IAM instance profile attached.
- **CloudWatch Alarm:**
  - Configures a CloudWatch alarm to monitor the CPU utilization of the EC2 instance and alert if it exceeds a specified threshold.

This setup is ideal for demonstrating infrastructure as code (IaC) best practices, AWS resource provisioning, and basic monitoring automation.

## Prerequisites
- An AWS account (Free Tier eligible recommended)
- AWS CLI installed and configured with your credentials/profile
- Terraform installed (https://www.terraform.io/downloads.html)

## Setup Instructions

1. **Clone or Download the Project**
   - Download this folder or clone the repository if using version control.

2. **Configure AWS Credentials**
   - Make sure your AWS CLI is configured with a profile you want to use:
     ```powershell
     aws configure --profile my-profile
     ```
   - Update the `profile` value in `main.tf` if needed.

3. **Initialize Terraform**
   ```powershell
   terraform init
   ```

4. **Review and (Optionally) Edit Variables**
   - Check `variables.tf` for region, AMI ID, and instance type. Update if needed.

5. **Apply the Terraform Configuration**
   ```powershell
   terraform apply
   ```
   - Type `yes` when prompted to approve resource creation.

6. **Verify in AWS Console**
   - Go to the EC2 dashboard and CloudWatch to see your instance and alarm.

7. **Destroy Resources After Demo**
   ```powershell
   terraform destroy
   ```
   - Type `yes` to confirm. This will remove all resources created by this demo.

## Notes
- The default configuration uses Free Tier-eligible resources, but always monitor your AWS usage to avoid unexpected charges.

---

For questions or issues, contact the project maintainer.
