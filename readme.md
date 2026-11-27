# AWS VPC Terraform Module

A lightweight Terraform module that creates an AWS VPC with configurable public and private subnets. If at least one public subnet is defined (`public = true`), the module automatically provisions an Internet Gateway, a public Route Table (`0.0.0.0/0`), and associates all public subnets with it.

## Features

- Creates an AWS VPC with a custom CIDR block and `Name` tag.
- Supports creating multiple public and private subnets across Availability Zones via `for_each`.
- Conditionally creates an **Internet Gateway**, **Route Table**, and **Route Table Associations** only when at least one subnet has `public = true`.

## Usage

```
provider "aws" {
  region = "us-east-2"
}

module "vpc" {
  source  = "<your-namespace>/<module-name>/aws"
  version = "1.0.0"

  vpc_config = {
    cidr_block = "10.0.0.0/16"
    name       = "my-vpc"
  }

  subnet_config = {
    public-subnet-1 = {
      cidr_block = "10.0.1.0/24"
      az         = "us-east-2a"
      public     = true
    }
    public-subnet-2 = {
      cidr_block = "10.0.2.0/24"
      az         = "us-east-2b"
      public     = true
    }
    private-subnet-1 = {
      cidr_block = "10.0.3.0/24"
      az         = "us-east-2a"
      public     = false
    }
  }
}
'''

