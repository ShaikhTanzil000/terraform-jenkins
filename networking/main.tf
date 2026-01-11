variable "vpc_name" {}
variable "vpc_cidr" {}
variable "cidr_public_subnet" {}
variable "cidr_private_subnet" {}
variable "eu_availability_zone" {}

output "dev_proj_1_vpc_id" {
    value = aws_vpc.dev_proj_1_vpc_eu_west_1.id
}

output "dev_proj_1_public_subnets" {
    value = aws_subnet.dev_proj_1_public_subnets.*.id
}

output "cidr_public_subnet" {
    value = aws_subnet.dev_proj_1_public_subnets.*.cidr_block
  
}

#Setup VPC

resource "aws_vpc" "dev_proj_1_vpc_eu_west_1" {
    cidr_block = var.vpc_cidr
    tags = {
        Name = var.vpc_name
    }
  
}

#Setup public subnet
resource "aws_subnet" "dev_proj_1_public_subnets" {
    vpc_id = aws_vpc.dev_proj_1_vpc_eu_west_1.id
    count = length(var.cidr_public_subnet)
    cidr_block = element(var.cidr_public_subnet, count.index)
    availability_zone = element(var.eu_availability_zone, count.index)
    tags = {
        Name = "dev-proj-public-subnet-${count.index + 1}"
    }
  
}

#Setup private subnet
resource "aws_subnet" "dev_proj_1_private_subnets" {
    vpc_id = aws_vpc.dev_proj_1_vpc_eu_west_1.id
    count = length(var.cidr_private_subnet)
    cidr_block = element(var.cidr_private_subnet, count.index)
    availability_zone = element(var.eu_availability_zone, count.index)
    tags = {
        Name = "dev-proj-private-subnet-${count.index + 1}"
    }
  
}       
#Internet Gateway

resource "aws_internet_gateway" "dev_proj_1_igw" {
    vpc_id = aws_vpc.dev_proj_1_vpc_eu_west_1.id
    tags = {
        Name = "internet-gateway-dev-proj-1"
    }
}

#Public Route Table
resource "aws_route_table" "dev_proj_1_public_rt" {
  
    vpc_id = aws_vpc.dev_proj_1_vpc_eu_west_1.id
    tags = {
        Name = "public-rt-dev-proj-1"
    }       

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.dev_proj_1_igw.id
}
}


#Associate Public Route Table with Public Subnets
resource "aws_route_table_association" "dev_proj_1_public_rt_assoc" {
    count = length(aws_subnet.dev_proj_1_public_subnets)
    subnet_id = aws_subnet.dev_proj_1_public_subnets[count.index].id
    route_table_id = aws_route_table.dev_proj_1_public_rt.id
}


#private Route Table

resource "aws_route_table" "dev_proj_1_private_rt" {
    vpc_id = aws_vpc.dev_proj_1_vpc_eu_west_1.id
    tags = {
        Name = "private-rt-dev-proj-1"
    }

  
}


#Associate Private Route Table with Private Subnets
resource "aws_route_table_association" "dev_proj_1_private_rt_assoc" {
    count = length(aws_subnet.dev_proj_1_private_subnets)
    subnet_id = element(aws_subnet.dev_proj_1_private_subnets.*.id, count.index)
    route_table_id = aws_route_table.dev_proj_1_private_rt.id
}