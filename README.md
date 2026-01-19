# Highly Available Web Application Infrastructure (AWS + Terraform)

This repository contains Terraform configurations to deploy a highly available, production-ready web application infrastructure on Amazon Web Services (AWS). The configuration is modular, well-documented, and designed for clarity and extensibility.

Key features

- Multi-AZ VPC with public and private subnets
- Application Load Balancer (ALB) for traffic distribution
- Auto Scaling Group (ASG) managed EC2 fleet for horizontal scalability
- Security Groups with least-privilege rules
- Outputs for integration with external automation and DNS

Prerequisites

- Terraform >= 1.0.0
- An AWS account with permissions to create VPCs, EC2, ALBs, IAM (if required), Auto Scaling, and related resources
- AWS CLI configured with appropriate credentials (or use environment variables)
- Recommended: AWS CLI v2 and a dedicated IAM user/role for Terraform operations

Repository layout

.\n├── main.tf           # Root module (wiring between modules)\n├── variables.tf      # Root-level input variables\n├── outputs.tf        # Root-level outputs\n├── terraform.tf      # Terraform settings (backend, required_version)\n├── providers.tf      # Provider configuration and provider-level settings\n└── modules/\n    ├── vpc/          # VPC, subnets, route tables, NAT gateways (if applicable)\n    ├── alb/          # Application Load Balancer, target groups, listeners\n    └── asg/          # Launch template/configuration, Auto Scaling Group, lifecycle policies

Usage

1. Initialize the working directory:

terraform init

2. Review the planned changes:

terraform plan -out plan.tfplan

3. Apply the plan (recommended to use an approved plan file in production):

terraform apply "plan.tfplan"

For quick testing only:

terraform apply

Configuration and variables

The following table lists commonly used root-level variables and their purpose. Edit values in a terraform.tfvars file or pass them via environment variables/CLI.

| Name                 | Description                       | Type         | Default |
|----------------------|-----------------------------------|--------------|---------|
| project_name         | Project name prefix               | string       | "ha-webapp" |
| vpc_cidr             | VPC CIDR block                    | string       | "10.0.0.0/16" |
| public_subnet_cidrs  | Public subnet CIDR blocks         | list(string) | ["10.0.1.0/24", "10.0.2.0/24"] |
| private_subnet_cidrs | Private subnet CIDR blocks (opt)  | list(string) | [] |
| instance_type        | EC2 instance type                 | string       | "t3.micro" |
| min_size             | Minimum ASG size                  | number       | 2 |
| max_size             | Maximum ASG size                  | number       | 4 |

Outputs

| Name         | Description                  |
|--------------|------------------------------|
| alb_dns_name | DNS name of the Application Load Balancer |
| asg_name     | Name of the Auto Scaling Group |

Security and best practices

- Do not commit AWS credentials or sensitive data to the repository. Use environment variables, a secrets manager, or Terraform Cloud/Enterprise for secure state and variable management.
- Use a remote backend (S3 + DynamoDB) for state locking in team environments.
- Use least-privilege IAM policies for the credentials used by Terraform.
- Review security group rules carefully and prefer managed rules where possible.
- Enable AWS Config / CloudTrail and monitoring for production environments.

Testing and validation

- Use terraform validate to check the configuration syntax:

terraform validate

- Use terraform fmt to format files consistently:

terraform fmt -recursive

- Consider running infrastructure tests (e.g., terratest, InSpec) in CI pipelines.

Contributing

Contributions, issues, and feedback are welcome. Please open an issue or submit a pull request with a clear description of the change and rationale.

License

This repository does not include a license file. Add a license if you want to permit reuse.

Contact

Maintainer: sunilkumarald
