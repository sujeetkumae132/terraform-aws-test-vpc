variable "vpc_config" {
    description="To Get the CIDR and Name of VPC from user"
    type = object({
        cidr_block =string
        name=string
        
    })
}


variable "subnet_config" {
    description="To Get the CIDR and az for the subnet from user"
    type = map(object({
        cidr_block =string
        az=string
        public=optional(bool,false)
    }))
}
