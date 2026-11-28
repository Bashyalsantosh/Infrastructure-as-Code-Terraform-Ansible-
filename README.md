# Infrastructure-as-Code-Terraform-Ansible-
# Infrastructure as Code: Terraform + Ansible + KVM

**A Secure, Automated and Auditable Infrastructure Provisioning Lab**

![Terraform](https://img.shields.io/badge/Terraform-1.11-844FBA?logo=terraform&logoColor=white)
![Ansible](https://img.shields.io/badge/Ansible-Configuration%20Management-EE0000?logo=ansible&logoColor=white)
![KVM](https://img.shields.io/badge/Virtualization-KVM%2FQEMU-607D8B)
![MinIO](https://img.shields.io/badge/State%20Storage-MinIO-C72E49?logo=minio&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/CI-GitHub%20Actions-2088FF?logo=githubactions&logoColor=white)
![Security](https://img.shields.io/badge/Focus-DevSecOps-success)

## 1. Project Overview

This project demonstrates an automated **Infrastructure as Code (IaC)** workflow for provisioning and securing Linux virtual machines using Terraform, KVM/QEMU, and Ansible.

It is designed as a practical infrastructure automation lab inspired by the operational and security requirements of regulated environments, including banking and central banking infrastructure.

The project integrates infrastructure provisioning, configuration management, operating system hardening, remote Terraform state management, CI validation, and security auditing into a repeatable workflow.

### Project Objectives

- Automate virtual machine provisioning using Terraform.
- Manage KVM/QEMU virtualization through libvirt.
- Configure Linux servers using Ansible.
- Implement SSH security and OS hardening.
- Store Terraform state remotely using MinIO.
- Validate infrastructure code through GitHub Actions.
- Assess system security using Lynis and OpenSCAP.
- Maintain an auditable, version-controlled infrastructure workflow.

## 2. Technology Stack

| Technology | Version | Purpose |
|---|---|---|
| Terraform | 1.11.x | Infrastructure provisioning |
| Libvirt Provider | ~> 0.7.6 | KVM virtual machine management |
| KVM/QEMU | Host-supported | Virtualization platform |
| Ansible | Compatible release | Configuration management |
| Lynis | Compatible release | Linux security auditing |
| OpenSCAP | Compatible release | Security compliance assessment |
| MinIO | Compatible release | Remote Terraform state storage |
| GitHub Actions | Latest | CI automation and validation |
| Ubuntu Server | Compatible release | Guest operating system |

**Note:** Actual compatibility should be verified against the selected host OS, Terraform provider, Ansible collections, and security content versions.

## 3. Infrastructure Architecture

The project follows a code-driven infrastructure deployment and security assessment workflow.

```mermaid
flowchart TD
    A[Developer] --> B[Git Repository]
    B --> C[Pull Request Review]
    C --> D[GitHub Actions CI]

    D --> E[Terraform Format and Validate]
    D --> F[Ansible Lint and Syntax Check]

    E --> G[Terraform Plan]
    F --> G

    G --> H[Terraform Apply]
    H --> I[KVM / QEMU]
    I --> J[Libvirt Virtual Machines]

    J --> K[Ansible Configuration]
    K --> L[OS Security Hardening]

    L --> M[Lynis Security Audit]
    L --> N[OpenSCAP Compliance Assessment]

    M --> O[Security Reports]
    N --> O

    O --> P[Audit and Review]
```

### Infrastructure Workflow

1. Developer creates infrastructure configuration.
2. Changes are committed to Git.
3. Pull requests initiate automated CI validation.
4. Terraform formatting and validation checks run.
5. Ansible syntax and lint checks run.
6. Terraform generates an infrastructure execution plan.
7. Approved changes provision virtual machines through libvirt.
8. Ansible configures and hardens the operating systems.
9. Lynis and OpenSCAP perform security assessments.
10. Assessment results are collected for audit and review.

**Important:** CI validation and production deployment are separate stages. Provisioning should require an approved execution plan and authorized deployment credentials.

## 4. Key Features

### 4.1 Infrastructure as Code

- Automated VM provisioning using Terraform.
- Declarative infrastructure definitions.
- Repeatable infrastructure deployment.
- Version-controlled infrastructure configuration.
- Terraform plan and apply workflow.
- Infrastructure lifecycle management.

### 4.2 Configuration Management

- Automated Linux server configuration.
- Standardized operating system settings.
- Package management and security updates.
- User and privilege management.
- SSH configuration management.
- Reusable Ansible roles and playbooks.

### 4.3 Security Hardening

The Ansible hardening role is designed to implement:

- Disable SSH root login.
- Disable password-based SSH authentication.
- Enforce SSH public-key authentication.
- Apply least-privilege access controls.
- Configure firewall policies.
- Apply secure system configurations.
- Audit Linux security settings.

Security assessment tools:

- **Lynis:** Identifies Linux security weaknesses and configuration gaps.
- **OpenSCAP:** Evaluates system configurations against supported security compliance profiles.

### 4.4 Remote Terraform State Management

MinIO provides S3-compatible object storage for remote Terraform state.

Security considerations:

- Keep Terraform state outside the Git repository.
- Restrict state access through dedicated credentials.
- Enable bucket versioning and backup where supported.
- Use TLS for remote storage connections.
- Avoid committing secrets or state files.
- Implement state locking only when supported by the selected backend.

**Note:** Terraform's S3-compatible backend locking capabilities depend on the configured backend and Terraform version. Do not assume MinIO automatically provides Terraform state locking.

### 4.5 GitOps and CI Automation

- Pull-request-based infrastructure changes.
- Automated Terraform formatting.
- Terraform initialization and validation.
- Ansible syntax validation.
- Ansible lint checks.
- Controlled changes through code review.
- Protected main branch.
- CI validation before merging.

## 5. Security Design

| Security Control | Implementation | Security Objective |
|---|---|---|
| SSH Root Login | Disabled | Reduce direct privileged access |
| Password SSH | Disabled | Reduce password-based attacks |
| SSH Authentication | Public-key based | Strengthen authentication |
| Terraform State | Remote MinIO storage | Protect infrastructure metadata |
| State Locking | Backend-supported mechanism | Prevent concurrent modifications |
| Git Workflow | Pull requests | Ensure review and accountability |
| CI Validation | GitHub Actions | Detect configuration errors |
| OS Hardening | Ansible | Maintain consistent configurations |
| Security Auditing | Lynis | Identify security weaknesses |
| Compliance Assessment | OpenSCAP | Evaluate security configurations |

**Security principle:** Never store private keys, cloud credentials, MinIO secrets, or sensitive Terraform state files in Git.

## 6. Repository Structure

```text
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
```

## 7. Getting Started

### 7.1 Prerequisites

Before deploying the infrastructure, prepare:

- Linux host with KVM/QEMU virtualization support.
- CPU virtualization enabled in BIOS/UEFI.
- Libvirt and required development dependencies.
- Terraform 1.11.
- Ansible.
- SSH key pair.
- MinIO server for remote state management.
- Git and GitHub repository access.

### 7.2 Prepare the Host

Follow the host setup guide:

```bash
docs/ubuntu-host-setup.md
```

Verify virtualization:

```bash
sudo apt update

sudo apt install -y qemu-kvm libvirt-daemon-system \
libvirt-clients virtinst bridge-utils

sudo systemctl enable --now libvirtd

virsh list --all
```

### 7.3 Configure SSH Access

Follow:

```text
docs/ssh-key-setup.md
```

Generate an SSH key pair if one does not already exist:

```bash
ssh-keygen -t ed25519 -C "terraform-ansible-lab"
```

Verify SSH connectivity to the provisioned VM:

```bash
ssh -i ~/.ssh/id_ed25519 ubuntu@VM_IP_ADDRESS
```

Replace `VM_IP_ADDRESS` with the actual VM address.

### 7.4 Initialize Terraform

Navigate to the Terraform directory:

```bash
cd terraform
```

Initialize the working directory:

```bash
terraform init
```

Format Terraform configuration:

```bash
terraform fmt -recursive
```

Validate the configuration:

```bash
terraform validate
```

Generate the execution plan:

```bash
terraform plan
```

### 7.5 Provision Infrastructure

After reviewing the Terraform execution plan:

```bash
terraform apply
```

Review the proposed changes and confirm deployment when prompted.

### 7.6 Configure Virtual Machines

Navigate to the Ansible directory:

```bash
cd ../ansible
```

Run the configuration playbook:

```bash
ansible-playbook -i inventory/hosts.ini site.yml
```

Verify connectivity:

```bash
ansible all -i inventory/hosts.ini -m ping
```

### 7.7 Run Security Assessments

**Lynis**

```bash
sudo lynis audit system
```

**OpenSCAP**

```bash
sudo oscap xccdf eval \
  --profile xccdf_org.ssgproject.content_profile_cis_level1_server \
  --results results.xml \
  /path/to/ssg-ubuntu-ds.xml
```

The OpenSCAP profile identifier and data stream path must match the security content installed for the target operating system.

## 8. Security Validation and Reporting

The project uses before-and-after assessments to evaluate the impact of security hardening.

| Security Metric | Before Hardening | After Hardening |
|---|---|---|
| Lynis Hardening Index | TBD | TBD |
| OpenSCAP CIS Compliance | TBD | TBD |
| SSH Root Login | TBD | TBD |
| Password Authentication | TBD | TBD |
| Firewall Configuration | TBD | TBD |
| Critical Security Findings | TBD | TBD |

**Assessment integrity:** Actual results will be recorded after running the security tools. No compliance scores, audit results, or security improvements are assumed in advance.

## 9. DevSecOps Practices Demonstrated

| Practice | Implementation |
|---|---|
| Infrastructure as Code | Terraform |
| Configuration Management | Ansible |
| Virtualization | KVM/QEMU |
| Infrastructure Validation | Terraform |
| OS Security Hardening | Ansible |
| Remote State Management | MinIO |
| Version Control | Git |
| CI Automation | GitHub Actions |
| Security Auditing | Lynis |
| Compliance Assessment | OpenSCAP |
| Change Management | Pull Requests |
| Infrastructure Reproducibility | Terraform + Ansible |

## 10. Learning Outcomes

By completing this project, you will gain practical experience in:

- Designing automated infrastructure provisioning workflows.
- Managing virtual infrastructure using Terraform and KVM.
- Automating Linux configuration using Ansible.
- Implementing SSH and operating system security controls.
- Managing remote Terraform state.
- Building infrastructure CI pipelines.
- Performing Linux security assessments.
- Applying auditability and change-management principles.
- Understanding infrastructure security practices in regulated environments.

## 11. Future Enhancements

The following capabilities are planned for future development:

- Multi-VM infrastructure deployment.
- Terraform remote state backup and recovery.
- Automated Ansible security testing.
- Prometheus and Grafana infrastructure monitoring.
- Centralized logging using Loki.
- Vulnerability scanning integration.
- Automated CIS compliance reporting.
- Disaster Recovery (DR) simulation.
- Infrastructure drift detection.
- Secrets management using HashiCorp Vault.
- Automated infrastructure deployment approval workflows.

## 12. Project Relevance: Banking and Central Bank Infrastructure

This lab demonstrates infrastructure automation concepts applicable to regulated IT environments.

Potential application areas include:

- Internal banking application infrastructure.
- Development and testing environments.
- Secure Linux server provisioning.
- Infrastructure configuration management.
- Security baseline enforcement.
- Infrastructure audit and reporting.
- Disaster recovery preparation.
- Infrastructure change management.

**Disclaimer:** This is an educational infrastructure automation lab inspired by regulated environments. It is not an official Nepal Rastra Bank deployment, certified CIS implementation, or production banking infrastructure.

## 13. Author

**Prem Sharma Bashyal**

Infrastructure as Code | DevOps | Cloud Infrastructure | Linux Security | Automation

---

**Project Focus:** Terraform + Ansible + KVM/QEMU + MinIO + DevSecOps

**Repository:** `Infrastructure-as-Code-Terraform-Ansible`




