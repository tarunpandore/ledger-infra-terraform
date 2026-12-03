variable "project_name" {
  type        = string
  description = "Project tag applied to compute resources"
}

variable "environment" {
  type        = string
  description = "Deployment environment (dev or prod)"
}

variable "name_prefix" {
  type        = string
  description = "Resource naming prefix"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID from network module"
}

variable "subnet_id" {
  type        = string
  description = "Private subnet ID where the app instance runs"
}

variable "alb_sg_id" {
  type        = string
  description = "ALB security group ID allowed to reach app_port"
}

variable "app_port" {
  type        = number
  default     = 3000
  description = "Application port exposed behind Nginx/ALB"
}

variable "ami_id" {
  type        = string
  default     = "ami-0c55b159cbfafe1f0"
  description = "AMI ID for the app host (LocalStack accepts standard AMI IDs)"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "EC2 instance size"
}
