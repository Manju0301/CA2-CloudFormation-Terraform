variable "environment_name" {
  description = "Name of the environment (e.g., dev, staging)"
  type        = string
  default     = "dev"
}
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}
variable "az_name" {
  type    = string
  default = "us-east-1a"
}
# Network Variables
variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}
variable "public_subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

# Compute Variables
variable "key_name" {
  description = "EC2 KeyPair name for SSH"
  type        = string
}
variable "instance_type" {
  type    = string
  default = "t3.micro"
}