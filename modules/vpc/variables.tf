variable "vpc_cidr" {
  type        = string
  description = "The IP range for the VPC"
}

variable "public_subnet_cidr" {
  type        = string
  description = "The IP range for the public subnet"
}

variable "private_subnet_cidr" {
  type        = string
  description = "The IP range for the private subnet"
}

variable "availability_zone" {
  type        = string
  description = "The AWS Availability Zone to deploy the subnets"
}

variable "environment" {
  type        = string
  description = "The deployment environment (e.g., production, development)"
}