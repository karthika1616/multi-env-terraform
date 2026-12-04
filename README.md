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

    E --> F[Environment-specific AWS Infrastructure]
    F --> G[VPC]
    G --> H[Public Subnet]
    H --> I[Internet Gateway]
    H --> J[Security Group]
    J --> K[EC2 Instance]
    K --> L[Nginx Web Server]

    G --> M[VPC Flow Logs]
    M --> N[CloudWatch Logs]
    N --> O[KMS Encryption]

    A --> P[S3 Remote State]
    P --> Q[DynamoDB State Locking]

    A --> R[Checkov Security Scanning]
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

### Navigate to the Development environment

```bash
cd environments/dev
```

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

**Note:** Repeat the process from the appropriate directory for Staging or Production when required.

## Security Validation

Run Checkov to scan Terraform configurations:

```bash
checkov -d . --framework terraform
```

The project uses Checkov to identify security misconfigurations in Terraform code. Some findings, such as public EC2 access for the demo website and EC2 configuration checks that could trigger instance replacement, are intentional design decisions and should be reviewed before deployment.

## Web Dashboard

The EC2 instance hosts a customized Nginx dashboard demonstrating a cloud infrastructure monitoring interface.

**Note:** Dashboard metrics are illustrative sample data, not live AWS monitoring metrics.
![NEXUS CLOUD Dashboard](website/nexus-cloud-dashboard.png)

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

## Live Demo

The NEXUS CLOUD dashboard is hosted on an AWS EC2 instance using Nginx.

**Live Website:** http://3.110.127.196

**Dashboard:** A responsive web dashboard demonstrating a multi-environment AWS infrastructure.