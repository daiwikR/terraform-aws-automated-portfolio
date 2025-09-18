# Specifies the cloud provider we are using (Amazon Web Services)
# Remove invalid import block. Use variable declarations in variables.tf or environment variables for credentials.

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configures the AWS provider with the region
# Terraform will automatically use the credentials we set up with "aws configure"

provider "aws" {
  region = "us-east-1"
}