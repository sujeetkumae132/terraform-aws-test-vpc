provider "aws" {
    region = "us-east-2"
}

module "private_vpc" {
    source = "./modules/vpc"

    vpc_config = {
        cidr_block = "10.1.0.0/16"
        name       = "isolated-private-vpc"
    }

    subnet_config = {
            app-private-1 = {
            cidr_block = "10.1.1.0/24"
            az         = "us-east-2a"
            public     = false
        }
        db-private-1 = {
            cidr_block = "10.1.2.0/24"
            az         = "us-east-2b"
            public     = false
        }
    }
}