# Basic example: an ECR repository for a custom Lambda runtime image, plus an
# SSM parameter holding the image reference for other tooling to read.

terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "runtime" {
  source = "../../"

  namespace  = "myorg"
  name       = "app"
  attributes = ["golang"]
}

output "repository_url" {
  value = module.runtime.repository_url
}
