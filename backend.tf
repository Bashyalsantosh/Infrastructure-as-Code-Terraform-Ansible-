terraform {
  backend "s3" {
    bucket = "nrb-tfstate"
    key    = "lab/terraform.tfstate"
    region = "us-east-1" # MinIO मा औपचारिकता मात्र

    endpoints = {
      s3 = "http://10.10.10.5:9000"
    }

    use_path_style              = true
    use_lockfile                = true  # state locking (Terraform >= 1.11)
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
  }
}
