terraform {
  required_version = ">= 1.7.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Bootstrap this bucket + DynamoDB table by hand once, then uncomment.
  # See infra/README.md for the bootstrap steps.
  # backend "s3" {
  #   bucket         = "your-portfolio-tfstate"
  #   key            = "portfolio/terraform.tfstate"
  #   region         = "us-east-1"
  #   dynamodb_table = "your-portfolio-tflock"
  #   encrypt        = true
  # }
}

provider "aws" {
  region = var.aws_region
}

# ACM certificates for CloudFront must live in us-east-1 regardless of
# where the rest of the stack is deployed.
provider "aws" {
  alias  = "us_east_1"
  region = "us-east-1"
}
