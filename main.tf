# Define the AWS provider and backend (e.g., S3 for state storage)
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# 1. Network Module (Creates VPC, Subnet)
module "network" {
  source = "../../modules/network"
  # ... other variables
  az_name = var.az_name # <-- PASS THE AZ

  # Variables are optional here, defaults are used if not provided
  vpc_cidr          = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
}

# 2. Compute Module (Creates EC2, SG)
module "compute" {
  source = "../../modules/compute"

  # Data flow: outputs from network module become inputs for compute module
  vpc_id           = module.network.vpc_id
  public_subnet_id = module.network.public_subnet_id

  # Variables defined in this root module's variables.tf
  key_name      = var.key_name
  instance_type = var.instance_type
}

# 3. Storage Module (Creates S3)
module "storage" {
  source = "../../modules/storage"

  # Environment-specific bucket name
  bucket_name      = "${var.environment_name}-modular-app-storage-${var.aws_region}"
  environment_name = var.environment_name
}