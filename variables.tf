variable "aws_region" {
  type        = string
  default     = "ap-south-1"
  description = "AWS region for resources"
}

variable "localstack_endpoint" {
  type        = string
  default     = "http://localhost:4566"
  description = "LocalStack emulator endpoint"
}

variable "project_name" {
  type        = string
  default     = "ledger-infra"
  description = "Project name used for resource naming and tags"
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Deployment environment (dev or prod)"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "CIDR block for the VPC"
}

variable "availability_zones" {
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
  description = "Availability zones for multi-AZ subnet layout"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
  description = "CIDR blocks for public subnets"
}

variable "private_subnet_cidrs" {
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
  description = "CIDR blocks for private subnets"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "EC2 instance type for the app host"
}

variable "app_port" {
  type        = number
  default     = 3000
  description = "Port where backend-ledger listens behind Nginx/ALB"
}
