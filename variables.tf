variable "aws_region" {
  type        = string
  description = "The AWS Region to deploy infrastructure into"
}

variable "vpc_cidr" {
  type        = string
  description = "The IP range for the main VPC"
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
  description = "The Availability Zone inside the selected region"
}

variable "environment" {
  type        = string
  description = "The environment name for tagging resources"
}