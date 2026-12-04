# Multi-Environment AWS Infrastructure with Terraform

## Project Overview

This project provisions and manages AWS infrastructure across Development, Staging, and Production environments using Terraform.

It follows Infrastructure as Code (IaC) practices with reusable Terraform modules, remote state management, security controls, centralized logging, and infrastructure security scanning.

## Architecture

```mermaid
flowchart TD
    A[Terraform] --> B[Dev Environment]
    A --> C[Staging Environment]
    A --> D[Production Environment]

    B --> E[Reusable Terraform Modules]
    C --> E
    D --> E

    E --> F[AWS VPC]
    F --> G[Public Subnet]
    G --> H[Internet Gateway]
    G --> I[Security Group]
    I --> J[EC2 Instance]
    J --> K[Nginx Web Server]

    F --> L[VPC Flow Logs]
    L --> M[CloudWatch Logs]
    M --> N[KMS Encryption]

    A --> O[S3 Remote State]
    O --> P[DynamoDB State Locking]

    A --> Q[Checkov Security Scanning]
```

## Technologies Used

- AWS: VPC, EC2, IAM, Security Groups, CloudWatch, KMS, S3, DynamoDB
- Terraform: Infrastructure as Code, modules, environment configuration, remote state
- Linux and Nginx
- Python and Checkov
- Git and GitHub

## Key Features

- Separate Development, Staging, and Production environments.
- Reusable Terraform modules for networking, security, and compute.
- Remote Terraform state stored in Amazon S3.
- State locking using DynamoDB.
- Custom VPC, public subnet, Internet Gateway, and route table.
- Restricted security group ingress and egress rules.
- EC2 instance with IAM instance profile.
- VPC Flow Logs integrated with CloudWatch.
- KMS encryption for CloudWatch log storage.
- Infrastructure security scanning using Checkov.
- Nginx-hosted cloud infrastructure dashboard.

## Project Structure

```text
multi-env-terraform/
│
├── environments/
│   ├── dev/
│   ├── staging/
│   └── prod/
│
├── modules/
│   ├── compute/
│   ├── network/
│   └── security/
│
├── website/
│   └── index.html
│
├── .gitignore
└── README.md
```

## Deployment

### Prerequisites

- AWS account
- AWS CLI configured with appropriate permissions
- Terraform installed
- Python and Checkov installed

### Initialize Terraform

```bash
terraform init
```

### Format Terraform files

```bash
terraform fmt -recursive
```

### Validate configuration

```bash
terraform validate
```

### Preview infrastructure changes

```bash
terraform plan
```

### Deploy infrastructure

```bash
terraform apply
```

Review the Terraform plan before approving deployment.

## Security Validation

Run Checkov to scan Terraform configurations:

```bash
checkov -d . --framework terraform
```

The project includes documented exceptions for EC2 configuration checks where changing the configuration could require replacing the existing instance or affect its access.

## Web Dashboard

The EC2 instance hosts a customized Nginx dashboard demonstrating a cloud infrastructure monitoring interface.

**Note:** Dashboard metrics are illustrative sample data, not live AWS monitoring metrics.

## Future Improvements

- Application Load Balancer and Auto Scaling.
- Private subnet architecture.
- AWS Systems Manager access.
- Jenkins CI/CD integration.
- Prometheus and Grafana monitoring.
- Automated Terraform security scanning in CI/CD.

## Learning Outcomes

- Designing multi-environment AWS infrastructure.
- Building reusable Terraform modules.
- Managing remote state and state locking.
- Implementing AWS networking and IAM security.
- Configuring centralized logging and encryption.
- Validating Infrastructure as Code with Checkov.

## Author

**Karthika Devi M S**

Aspiring AWS Cloud / DevOps Engineer

GitHub: [karthika1616](https://github.com/karthika1616)
