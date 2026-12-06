# Dec2026_709_Pathnex

## 30-Day Practical DevOps Engineering Challenge

### Project Overview

This repository contains a structured 30-day practical DevOps learning challenge focused on developing hands-on engineering skills through daily implementation exercises.

The challenge covers Infrastructure as Code (IaC), configuration management, Kubernetes orchestration, and Linux automation.

Each day includes practical tasks, reference implementations, and hands-on coding exercises.

## Technologies Covered

| Technology | Practical Implementation |
|---|---|
| Ansible | Configuration management using YAML playbooks |
| Terraform | AWS infrastructure provisioning |
| Kubernetes | Container orchestration using Kubernetes YAML manifests |
| Shell Scripting | Linux administration and automation |

## AWS EC2 Instance Types

The Terraform exercises use the following AWS EC2 instance types:

- `c5.xlarge`
- `r5.2xlarge`
- `r6i.4xlarge`
- `c6i.8xlarge`
- `c6a.12xlarge`

**Note:** Verify AWS regional availability, service quotas, and pricing before provisioning resources. Always clean up unused infrastructure to avoid unnecessary costs.

## Naming Convention

All resources follow the Pathnex naming convention.

Examples:

- EC2 Instance: `PathnexEC2`
- VPC: `PathnexVPC`
- Kubernetes Deployment: `PathnexDeployment`

## Repository Structure

```text
Dec2026_709_Pathnex/
│
├── README.md
├── .gitignore
│
├── Day01/
│   ├── Ansible/
│   ├── Terraform/
│   ├── Kubernetes/
│   └── Shell-Scripting/
│
├── Day02/
│   ├── Ansible/
│   ├── Terraform/
│   ├── Kubernetes/
│   └── Shell-Scripting/
│
├── Day03/
│   ├── Ansible/
│   ├── Terraform/
│   ├── Kubernetes/
│   └── Shell-Scripting/
│
├── ...
│
└── Day30/
    ├── Ansible/
    ├── Terraform/
    ├── Kubernetes/
    └── Shell-Scripting/
```

## Daily Learning Methodology

Every day consists of four practical implementation tasks:

1. Ansible YAML task
2. Terraform AWS EC2 task
3. Kubernetes YAML task
4. Shell scripting task

### Coding Practice Guidelines

Students are expected to:

1. Understand the task requirements.
2. Study the reference implementation.
3. Rewrite all code manually from scratch.
4. Execute and validate the implementation.
5. Troubleshoot errors independently.
6. Document key concepts and observations.

The objective is to develop coding speed, technical understanding, troubleshooting ability, and independent implementation skills.

## Engineering Best Practices

- Maintain version control using Git.
- Use meaningful commit messages.
- Follow consistent naming conventions.
- Keep infrastructure code organized.
- Validate YAML and Terraform configurations.
- Avoid hardcoding credentials and secrets.
- Document implementation and troubleshooting steps.
- Clean up AWS resources after completing exercises.

## Security Guidelines

- Never commit AWS access keys or secret credentials.
- Use secure AWS authentication methods.
- Never commit Terraform state files.
- Keep sensitive configuration outside version control.
- Review infrastructure costs before deployment.

## Learning Objective

By completing this 30-day challenge, students should strengthen their practical understanding of DevOps tools and develop the ability to independently implement, execute, troubleshoot, and explain common DevOps engineering tasks.

---

**Happy Learning!**

<<<<<<< HEAD
**Pathnex – Practical DevOps Engineering Challenge**
=======
**Pathnex – Practical DevOps Engineering Challenge**
>>>>>>> origin/main
