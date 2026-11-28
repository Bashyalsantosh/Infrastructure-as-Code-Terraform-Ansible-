# Infrastructure-as-Code-Terraform-Ansible-
nrb-iac/
├── README.md
├── .gitignore
├── .gitlab-ci.yml
├── CODEOWNERS
├── .pre-commit-config.yaml
├── terraform/
│   ├── backend.tf
│   ├── versions.tf
│   ├── variables.tf
│   ├── main.tf
│   ├── outputs.tf
│   ├── cloud-init.tpl
│   └── network-config.tpl
├── ansible/
│   ├── ansible.cfg
│   ├── requirements.yml
│   ├── inventory/hosts.ini
│   ├── site.yml
│   └── roles/hardening/{tasks,handlers,templates,defaults}/
└── docs/
    ├── architecture.md
    └── runbook.md
