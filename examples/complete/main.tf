provider "aws" {
    region = "us-east-2"
}

data "aws_availability_zones" "available" {
    state = "available"
}

module "vpc" {
    source = "./modules/vpc"

    vpc_config = {
        cidr_block = "10.0.0.0/16"
        name       = "complete-vpc-example"
    }

    subnet_config = {
        public-subnet-1 = {
        cidr_block = "10.0.1.0/24"
        az         = data.aws_availability_zones.available.names[0]
        public     = true
        }
        public-subnet-2 = {
        cidr_block = "10.0.2.0/24"
        az         = data.aws_availability_zones.available.names[1]
        public     = true
        }
        private-subnet-1 = {
        cidr_block = "10.0.3.0/24"
        az         = data.aws_availability_zones.available.names[0]
        public     = false
        }
        private-subnet-2 = {
        cidr_block = "10.0.4.0/24"
        az         = data.aws_availability_zones.available.names[1]
        public     = false
        }
    }
}

output "vpc_id" {
    value = module.vpc.vpc_id
}