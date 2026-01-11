variable "vpc_cidr" {
    description = "The CIDR block for the VPC"
    type = string
}

variable "vpc_name" {
    description = "The name of the VPC"
    type = string
}   

variable "cidr_public_subnet" {
    description = "List of CIDR blocks for public subnets"
    type = list(string)     
}

variable "cidr_private_subnet" {
    description = "List of CIDR blocks for private subnets"
    type = list(string)     
}

variable "eu_availability_zone" {
     
    description = "List of availability zones"
    type = list(string)     
}

variable "bucket_name" {
    description = "The name of the S3 bucket"
    type = string
}

variable "ami_id" {
  type = string
}   

variable "public_key" {
 type = string  
  
}