Project Overview

This project demonstrates infrastructure provisioning on AWS using Terraform.
It follows real-world DevOps best practices such as:

Infrastructure as Code (IaC)

Remote Terraform State

State Locking

Automated server bootstrapping

Scalable EC2 provisioning

The setup provisions:

EC2 instances

Security Groups

Automated software installation using user_data

Remote Terraform state using S3 + DynamoDB

🧠 Why This Project?

In real production environments:

Infrastructure must be repeatable

Multiple engineers work on the same codebase

Accidental changes must be prevented

Manual server setup must be avoided

This project solves all of the above using Terraform.

🗂️ Folder Structure
ec2-terraform/
 ├── provider.tf     # AWS provider configuration
 ├── backend.tf      # Remote state & locking
 ├── variables.tf    # Input variables
 ├── main.tf         # EC2 & Security Group resources
 ├── output.tf       # Outputs (IPs, IDs)
 └── README.md

🛠️ Tools & Technologies Used
Tool	Purpose
Terraform	Infrastructure provisioning
AWS EC2	Compute service
AWS S3	Remote Terraform state
DynamoDB	State locking
Security Groups	Network security
user_data	Server bootstrapping
Linux	OS environment
🔐 Remote State Configuration

Terraform state is stored remotely for safety and collaboration.

Why Remote State?

Prevents state file loss

Enables team collaboration

Avoids concurrent infrastructure changes

Enables rollback using S3 versioning

Backend Used

S3 → Stores terraform.tfstate

DynamoDB → Handles state locking

🚀 Infrastructure Components
1️⃣ AWS Provider

Connects Terraform with AWS

Region is configurable using variables

2️⃣ Security Group

Acts as a virtual firewall

Allows:

SSH (22)

HTTP (80)

Ensures minimal access (security best practice)

3️⃣ EC2 Instance

Amazon Linux instance

Created using Terraform

SSH access using key pair

4️⃣ user_data Bootstrapping

On first boot, the EC2 instance automatically:

Updates OS packages

Installs Docker

Installs Nginx

Starts required services

👉 No manual SSH setup required

5️⃣ Multiple EC2 Instances

Uses count for horizontal scaling

Enables future load balancer or auto-scaling use

🔁 Terraform Provisioning Flow
terraform init   → Initialize backend & provider
terraform plan   → Preview changes
terraform apply  → Create infrastructure
terraform destroy → Clean up resources

🔒 State Locking (Important)

DynamoDB ensures only one Terraform apply at a time

Prevents infrastructure corruption

Essential for production & team environments

📤 Outputs

After terraform apply, Terraform displays:

EC2 public IP address

This is useful for:

SSH access

Ansible inventory

Application access

Monitoring tools

🧪 Example Use Cases

Hosting web applications

Dev/Test environments

Learning DevOps & Terraform

Base infrastructure for Kubernetes/EKS

CI/CD pipeline targets

🎯 Best Practices Followed

✅ Infrastructure as Code
✅ Remote state management
✅ State locking
✅ Automated provisioning
✅ Scalable architecture
✅ Clean separation of concerns

🧠 Interview Explanation (One Line)

“This project provisions AWS EC2 infrastructure using Terraform with remote state stored in S3 and state locking via DynamoDB, following production-level DevOps best practices.”

🚀 Future Enhancements

Add Application Load Balancer (ALB)

Auto Scaling Group

Ansible configuration management

CI/CD pipeline (GitHub Actions / Jenkins)

Blue-Green deployment

EKS integration

👤 Author

Akshay Jadhav
DevOps | Cloud | Terraform | AWS