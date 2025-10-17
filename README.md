# AWS Multi-Resource Terraform Project

## Overview
This project uses Terraform to provision a multi-tier application infrastructure on AWS. It demonstrates modular infrastructure-as-code practices, including reusable modules for EC2, security groups, and load balancers. The setup is suitable for scalable web applications with separate web and app tiers, each behind its own Application Load Balancer (ALB) and managed by Auto Scaling Groups (ASG).

## Features
- Modular Terraform structure for easy maintenance and reuse
- Automated provisioning of VPC, subnets, security groups, EC2 instances, ALBs, and ASGs
- Tagging for cost allocation and environment management
- Outputs for key resources (ALB DNS, instance IDs, security group IDs)
- Parameterized for different environments (dev, prod, etc.)

## Directory Structure
```
.
├── main.tf                # Root module wiring all resources and modules
├── outputs.tf             # Root outputs for key resource attributes
├── provider.tf            # Provider and Terraform version configuration
├── variables.tf           # Root input variables
├── terraform.tfstate      # Terraform state file (not versioned)
├── ec2/                   # EC2 module: launch templates, ASGs, ALBs
│   ├── main.tf
│   ├── data.tf
│   ├── outputs.tf
│   └── variables.tf
├── securitygroup/         # Security group module
│   ├── main.tf
│   ├── data.tf
│   ├── outputs.tf
│   └── variables.tf
└── README.md              # Project documentation
```

## Modules
### EC2 Module (`ec2/`)
- **Resources:**
  - Launch templates for web and app instances
  - Auto Scaling Groups for web and app tiers
  - Application Load Balancers and target groups
- **Data Sources:**
  - Query EC2 instances by tag
- **Outputs:**
  - ALB DNS names, launch template IDs

### Security Group Module (`securitygroup/`)
- **Resources:**
  - Security groups for web/app ELBs and EC2 instances
  - Ingress/egress rules for tiered communication
- **Outputs:**
  - Security group IDs

## Variables
Variables are defined in `variables.tf` files at both the root and module levels. Key variables include:
- `vpc_id`: VPC to deploy resources
- `subnet_id`: List of subnets for ASGs/ALBs
- `ami_id`: AMI for EC2 instances
- `instance_type`: EC2 instance type
- `min_size`, `max_size`, `desired_capacity`: ASG scaling parameters
- Security group IDs for each tier

## Outputs
Key outputs include:
- `web_instance_ids`, `app_instance_ids`: IDs of EC2 instances (queried by tag)
- `web_alb_dns_name`, `app_alb_dns_name`: DNS names for ALBs
- `web_launch_template_id`, `app_launch_template_id`: Launch template IDs
- Security group IDs

## Usage
1. **Initialize Terraform:**
   ```bash
   terraform init
   ```
2. **Validate the configuration:**
   ```bash
   terraform validate
   ```
3. **Plan the deployment:**
   ```bash
   terraform plan -var-file=dev.tfvars
   ```
4. **Apply the configuration:**
   ```bash
   terraform apply -var-file=dev.tfvars
   ```
5. **View Outputs:**
   After apply, Terraform will display the outputs defined in `outputs.tf`.

## Customization
- Edit `dev.tfvars` or create your own `.tfvars` file to override variables for different environments.
- Modify module variables to change instance types, scaling parameters, or network settings.

## Prerequisites
- [Terraform](https://www.terraform.io/downloads.html) >= 1.7
- AWS credentials configured (via environment variables, AWS CLI, or shared credentials file)
- Sufficient IAM permissions to create VPC, EC2, ALB, and related resources

## Notes
- Ensure your AWS region in `provider.tf` matches your intended deployment region.
- The `terraform.tfstate` file should be stored securely and not committed to version control.
- Destroy resources with caution:
   ```bash
   terraform destroy -var-file=dev.tfvars
   ```

## License
This project is provided for educational and demonstration purposes.


