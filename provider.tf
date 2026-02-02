terraform {
  required_version = "~> 1.14.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "dev-mine-tf-bucket"
    key          = "devsecops-interview/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
    profile      = "devsecops"
  }
}

provider "aws" {
  region  = "ap-south-1"
  profile = "devsecops"
}

provider "tls" {}
