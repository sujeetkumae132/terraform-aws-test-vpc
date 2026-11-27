provider "aws" {
    region = "us-east-2"
}


resource "aws_vpc" "main_vpc" {
    cidr_block = var.vpc_config.cidr_block
    tags = {
        Name=var.vpc_config.name
    }
}


resource "aws_subnet" "main_subnet" {
    vpc_id = aws_vpc.main_vpc.id
    for_each = var.subnet_config  #key={cidr,az}

    cidr_block = each.value.cidr_block
    availability_zone = each.value.az

    tags = {
        Name=each.key
    }
}


## internet gateway if there is atleast one public subnet

# locals to get the input either public=true or false
locals {
    public_subnet={
        for key,config in var.subnet_config: key => config if config.public
    }

    private_subnet={
        for key,config in var.subnet_config: key => config if !config.public
    }
}

resource "aws_internet_gateway" "main_ig" {
    vpc_id = aws_vpc.main_vpc.id
    count = length(local.public_subnet) > 0 ? 1 : 0   ## ternary operation like if and else
}


# routing table
resource "aws_route_table" "main_rt" {
    count = length(local.public_subnet) > 0 ? 1 : 0 # it will create of boolean
    vpc_id = aws_vpc.main_vpc.id
    route {
        cidr_block="0.0.0.0/0"
        gateway_id=aws_internet_gateway.main_ig[0].id
    }
}

# table association
resource "aws_route_table_association" "main-at" {
    for_each = local.public_subnet  # here we use if subnet have public

    subnet_id = aws_subnet.main_subnet[each.key].id
    route_table_id = aws_route_table.main_rt[0].id
}