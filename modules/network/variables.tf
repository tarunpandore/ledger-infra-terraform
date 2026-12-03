variable "project_name" {
  type        = string
  description = "Project tag applied to all network resources"
}

variable "environment" {
  type        = string
  description = "Deployment environment (dev or prod)"
}

variable "name_prefix" {
  type        = string
  description = "Resource naming prefix"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC"
}

variable "availability_zones" {
  type        = list(string)
  description = "Availability zones for public and private subnets"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "CIDR blocks for public subnets"
}

variable "private_subnet_cidrs" {
  type        = list(string)
  description = "CIDR blocks for private subnets"
}
