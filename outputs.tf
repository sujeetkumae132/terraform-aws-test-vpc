output "vpc_id" {
    value = aws_vpc.main_vpc.id
}


# we use locals because my subnet is using as an object where i have key and inside it multiple values
# we are calling this local from main.tf file
locals {
    public_subnet_output={
        for key, value in local.public_subnet: key => {
            subnet_id=aws_subnet.main_subnet[key].id
            az=aws_subnet.main_subnet[key].availability_zone
        }   
    }

    private_subnet_output={
        for key, value in local.private_subnet: key => {
            subnet_id=aws_subnet.main_subnet[key].id
            az=aws_subnet.main_subnet[key].availability_zone
        }   
    }
}


output "public_subnet" {
    value = local.public_subnet_output
}


output "private_subnet" {
    value = local.private_subnet_output
}