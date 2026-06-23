# 1. تعريف الـ Provider وإصداره للتعامل مع AWS
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# 2. تحديد المنطقة الجغرافية (Region) التي سيتم بناء الشبكة فيها
provider "aws" {
  region = var.aws_region
}

# 3. استدعاء الموديل الداخلي الذي كتبناه وتمرير المتغيرات له
module "vpc" {
  source              = "./modules/vpc"
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  availability_zone   = var.availability_zone
  environment         = var.environment
}