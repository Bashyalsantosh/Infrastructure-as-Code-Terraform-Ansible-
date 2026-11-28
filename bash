cd terraform
export TF_VAR_ssh_public_key="$(cat ~/.ssh/nrb_lab.pub)"
terraform init
terraform fmt -check
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
