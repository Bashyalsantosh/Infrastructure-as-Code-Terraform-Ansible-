# Infrastructure-as-Code-Terraform-Ansible-



Purpose

Terraform

1.11

Infrastructure provisioning

Libvirt Provider

~> 0.7.6

KVM virtual machine management

KVM/QEMU

Host-supported

Virtualization platform

Ansible

Compatible release

Configuration management and OS hardening

Lynis

Latest compatible

Security auditing

OpenSCAP

Compatible release

CIS-oriented security compliance assessment

MinIO

Compatible release

Remote Terraform state storage

GitHub Actions

Latest

CI automation and validation

Infrastructure Workflow

              Developer
                  |
                  v
             Git Repository
                  |
                  v
           Pull Request Review
                  |
                  v
           GitHub Actions CI
                  |
          +-------+-------+
          |               |
          v               v
    Terraform Format   Ansible Lint
          |               |
          +-------+-------+
                  |
                  v
          Terraform Provisioning
                  |
                  v
             KVM / libvirt
                  |
                  v
             Virtual Machines
                  |
                  v
          Ansible Configuration
                  |
                  v
            OS Hardening
                  |
          +-------+-------+
          |               |
          v               v
        Lynis          OpenSCAP
          |               |
          +-------+-------+
                  |
                  v
          Security Assessment
                  |
                  v
           Audit & Reporting

Key Features

1. Infrastructure as Code

Automated VM provisioning using Terraform.

Declarative infrastructure configuration.

Repeatable infrastructure deployment.

Version-controlled infrastructure definitions.

Terraform plan and apply workflow.

2. Configuration Management

Automated OS configuration using Ansible.

Standardized server configuration.

Automated package and security updates.

User and privilege management.

SSH configuration management.

3. Security Hardening

Disable SSH root login.

Disable password-based SSH authentication.

Enforce SSH public-key authentication.

Apply least-privilege access controls.

Configure firewall policies.

Apply secure system configurations.

Perform security assessments using Lynis and OpenSCAP.

4. Secure Terraform State Management

Store Terraform state remotely using MinIO.

Keep infrastructure state outside the Git repository.

Enable state locking where supported by the selected backend.

Restrict access to state files.

Avoid committing secrets and sensitive infrastructure data.

5. GitOps and CI Automation

Pull-request-based infrastructure changes.

Automated Terraform formatting and validation.

Ansible syntax and lint checks.

Controlled changes through code review.

Protected main branch.

CI-based validation before merging.

Security Design Decisions

Security Control

Implementation

Why It Matters

SSH Root Login

Disabled

Reduces direct privileged access

Password SSH

Disabled

Prevents password-based SSH attacks

SSH Authentication

Public-key based

Improves authentication security

Terraform State

Remote MinIO backend

Protects sensitive infrastructure metadata

State Locking

Backend-supported locking

Prevents concurrent state modifications

Git Workflow

Pull requests

Provides review and accountability

CI Validation

GitHub Actions

Detects configuration errors before deployment

OS Hardening

Ansible

Ensures consistent security configurations

Compliance Checks

Lynis / OpenSCAP

Identifies security configuration gaps

Repository Structure

terraform-ansible-iac-lab/
│
├── .github/
│   └── workflows/
│       └── ci.yml
│
├── docs/
│   ├── ubuntu-host-setup.md
│   ├── ssh-key-setup.md
│   ├── architecture.md
│   └── security-design.md
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── providers.tf
│   └── versions.tf
│
├── ansible/
│   ├── inventory/
│   ├── roles/
│   │   └── hardening/
│   ├── group_vars/
│   ├── site.yml
│   └── ansible.cfg
│
├── security/
│   ├── lynis/
│   └── openscap/
│
├── reports/
│   └── .gitkeep
│
├── .gitignore
└── README.md

Getting Started

Prerequisites

Linux host with KVM/QEMU support.

libvirt and its development dependencies.

Terraform 1.11.

Ansible.

SSH key pair.

MinIO server for remote state management.

Step 1: Prepare the Host

Follow the host setup documentation:

docs/ubuntu-host-setup.md

Step 2: Configure SSH Access

Follow:

docs/ssh-key-setup.md

Step 3: Initialize Terraform

cd terraform

terraform init

terraform fmt -recursive

terraform validate

terraform plan

Step 4: Provision Infrastructure

After reviewing the execution plan:

terraform apply

Step 5: Configure Virtual Machines

cd ../ansible

ansible-playbook -i inventory/hosts.ini site.yml

Step 6: Run Security Assessments

Lynis:

lynis audit system

OpenSCAP:

oscap xccdf eval \
  --profile xccdf_org.ssgproject.content_profile_cis_level1_server \
  --results results.xml \
  /path/to/ssg-ubuntu-ds.xml

Note: OpenSCAP profile identifiers and data stream paths must match the installed operating system's security content.

Security Validation & Results

The following table is intended to record actual before-and-after assessment results.

Security Metric

Before Hardening

After Hardening

Lynis Hardening Index

TBD

TBD

OpenSCAP CIS Compliance

TBD

TBD

SSH Root Login

TBD

TBD

Password Authentication

TBD

TBD

Firewall Configuration

TBD

TBD

Critical Security Findings

TBD

TBD

Note: Results will be populated after running the security assessments. No compliance scores or security improvements are assumed.

DevSecOps Practices Demonstrated

Infrastructure as Code (IaC)

Configuration Management

Infrastructure Validation

SSH Security Hardening

Remote State Management

Git-Based Change Management

Pull Request Reviews

CI Automation

Security Auditing

Compliance Assessment

Infrastructure Reproducibility

Learning Outcomes

By completing this project, you will gain practical experience in:

Designing automated infrastructure provisioning workflows.

Managing virtual infrastructure using Terraform and KVM.

Automating Linux configuration using Ansible.

Implementing SSH and operating system security controls.

Managing Terraform remote state.

Building infrastructure CI pipelines.

Performing Linux security assessments.

Applying auditability and change-management principles.

Future Enhancements

Multi-VM infrastructure deployment.

Terraform remote state backup and recovery.

Automated Ansible security testing.

Prometheus and Grafana infrastructure monitoring.

Centralized logging using Loki.

Vulnerability scanning integration.

Automated CIS compliance reporting.

Disaster Recovery (DR) simulation.

Infrastructure drift detection.

Secrets management integration using HashiCorp Vault.

Disclaimer

This project is an independent educational implementation inspired by infrastructure automation and security requirements commonly found in regulated financial institutions.

It is not affiliated with, endorsed by, or connected to Nepal Rastra Bank (NRB).
