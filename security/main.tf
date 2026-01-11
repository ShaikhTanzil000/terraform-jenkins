variable vpc_id  {}

variable ec2_jenkins_sg_name  {}

variable ec2_sg_name {}

output "sg_ec2_ssh_http_id" {
    value = aws_security_group.ec2_sg_ssh_http.id   
}

output "ec2_jenking_for_8080_id" {
    value = aws_security_group.ec2_jenking_for_8080.id
  
}

 resource "aws_security_group" "ec2_sg_ssh_http" {
    name        = var.ec2_sg_name
    description = "Security group for EC2 instances enable port 22, 80 and 443"
    vpc_id      = var.vpc_id

    ingress {
        description = "Allow remote SSH from anywhere"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

        ingress {
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }


    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
 }

 resource "aws_security_group" "ec2_jenking_for_8080" {
    name        = var.ec2_jenkins_sg_name
    description = "Security group for EC2 Jenkins enable port 8080"
    vpc_id      = var.vpc_id

    ingress {
        description = "Allow remote access to Jenkins from anywhere"
        from_port   = 8080
        to_port     = 8080
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
   
 }
    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

 }