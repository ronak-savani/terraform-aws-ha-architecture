# AWS HA Architecture Terraform Project

This Terraform project provisions a High Availability (HA) architecture on AWS, suitable for deploying resilient web applications. It includes a VPC with public and private subnets across multiple availability zones, security groups, and an RDS MySQL instance.

## Architecture Highlights
- **VPC**: Custom VPC with public, private (app/lan), and database subnets.
- **Availability**: Deployed across 2 Availability Zones (AZs) for high availability.
- **Networking**:
  - Internet Gateway for public subnet access.
  - Separate route tables for granular traffic control.
- **Security**:
  - Segregated Security Groups for different layers (Management, WAN, LAN, Database).
- **Database**:
  - Amazon RDS for MySQL in private subnets.

## Prerequisites
- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- [AWS CLI](https://aws.amazon.com/cli/) configured with appropriate permissions.

## Getting Started

### 1. Clone the repository
```bash
git clone <repository-url>
cd terraform-aws-ha-architecture
```

### 2. Configure Variables
Copy the example variables file to `terraform.tfvars` and update with your specific values.
**Note:** `terraform.tfvars` contains sensitive information and is git-ignored.

```bash
cp terraform.tfvars.example terraform.tfvars
```
Edit `terraform.tfvars`:
```hcl
project_name = "my-ha-project"
test_mysql_password = "your-secure-password"
# ... update other variables as needed
```

### 3. Initialize Terraform
Initialize the project to download providers and modules.
```bash
terraform init
```
*Note: The default `backend.tf` has S3 backend configuration commented out. To use S3 backend, uncomment and configure it, or use local state (default).*

### 4. Plan
Preview the resources that will be created.
```bash
terraform plan
```

### 5. Apply
Provision the infrastructure.
```bash
terraform apply
```

## Structure
- `main.tf`: Root configuration calling modules.
- `variables.tf`: Input variable definitions.
- `terraform.tfvars.example`: Template for input values.
- `modules/`:
    - `vpc`: VPC, subnets, route tables, IGW.
    - `security_groups`: Security group definitions.
    - `rds`: RDS instance configuration.
    - `subnet`: (If applicable) Subnet modules.

## Security Note
Never commit `terraform.tfvars` or `.tfstate` files with sensitive data to version control. This project is configured to ignore these files.
