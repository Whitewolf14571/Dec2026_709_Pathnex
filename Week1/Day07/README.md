# Pathnex DevOps – Day 07

## Overview

This project covers practical DevOps tasks involving Ansible, Terraform, Docker, Kubernetes, and Shell scripting.

## 1. Ansible – Nginx Configuration Management

**Files:**
- `Ansible/inventory/hosts.ini`
- `Ansible/playbooks/setup-nginx.yml`
- `Ansible/nginx.conf`

**Tasks:**
- Install Nginx.
- Deploy a custom Nginx configuration.
- Start and enable the Nginx service.
- Restart Nginx using an Ansible handler when configuration changes.

## 2. Terraform – AWS EC2 Infrastructure

**Files:**
- `Terraform/main.tf`
- `Terraform/variables.tf`
- `Terraform/outputs.tf`

**Tasks:**
- Configure the AWS provider.
- Identify the latest Amazon Linux 2023 AMI.
- Create an EC2 IAM role and instance profile.
- Configure an EC2 security group.
- Provision an EC2 instance.
- Enable IMDSv2.
- Export infrastructure details using Terraform outputs.

## 3. Docker – Java Application

**Files:**
- `Docker/Hello.java`
- `Docker/Dockerfile`

**Tasks:**
- Create a Java Hello World application.
- Use Java 17 as the Docker base image.
- Compile and execute the Java application inside a container.

## 4. Kubernetes – ConfigMap and Secret

**File:**
- `Kubernetes/configmap-secret.yaml`

**Tasks:**
- Define a ConfigMap for application configuration.
- Define a Secret for sensitive configuration.
- Understand Kubernetes configuration and secret management.

Note: The Secret value is base64 encoded, not encrypted.

## 5. Shell Scripting – Log Archiving

**File:**
- `Shell/archive_logs.sh`

**Tasks:**
- Create a backup directory.
- Generate timestamped log archives.
- Compress log files using tar and gzip.
- Display the archive location.

## Project Structure

```text
Day07/
├── Ansible/
│   ├── inventory/
│   ├── playbooks/
│   └── nginx.conf
├── Docker/
│   ├── Dockerfile
│   └── Hello.java
├── Kubernetes/
│   └── configmap-secret.yaml
├── Shell/
│   └── archive_logs.sh
└── Terraform/
    ├── main.tf
    ├── variables.tf
    ├── outputs.tf
    └── .terraform.lock.hcl
```

## Learning Objectives

- Infrastructure as Code using Terraform.
- Configuration management using Ansible.
- Containerization using Docker.
- Kubernetes configuration management.
- Linux automation using Shell scripting.

