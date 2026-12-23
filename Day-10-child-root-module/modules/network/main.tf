resource "aws_vpc" "vpc-project" {
  cidr_block = var.vpc_cidr
}

resource "aws_subnet" "subnet-1" {
    cidr_block = var.subnet_cidr  
    vpc_id = aws_vpc.vpc-project.id
}

output subnet_id {
    value = aws_subnet.subnet-1.id
  
}