# resource "aws_vpc" "dev" {
#   cidr_block = "10.0.0.0/16"
#   tags = {
#     Name = "dev-vpc"
#   }
  
# }
# resource "aws_subnet" "public-subnet-1" {
#   cidr_block = "10.0.1.0/24"
#   vpc_id = aws_vpc.dev.id
#   availability_zone = "us-east-1a"
# }
# resource "aws_subnet" "private-subnet-2" {
#   cidr_block = "10.0.2.0/24"
#   vpc_id = aws_vpc.dev.id
#   availability_zone = "us-east-1a"
# }
# resource "aws_internet_gateway" "dev-igw-" {
#   vpc_id = aws_vpc.dev.id
#   tags = {
#     Name = "dev-igw"
#   }
# }
# resource "aws_route_table" "dev-route-table-public-1" {
#   vpc_id = aws_vpc.dev.id
#   route {
#     cidr_block = "0.0.0.0/0"
#     gateway_id = aws_internet_gateway.dev-igw.id
#   }
# }

# resource "aws_route_table_association" "dev-public-1-association" {
#   subnet_id      = aws_subnet.dev-public-1.id
#   route_table_id = aws_route_table.dev-route-table-public-1.id
# }


# resource "aws_security_group" "dev-sg" {
#   name        = "dev-sg"
#   description = "Allow HTTP and SSH inbound traffic"
#   vpc_id      = aws_vpc.dev.id

#   # Inbound - HTTP
#   ingress {
#     from_port   = 80
#     to_port     = 80
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#   # Inbound - SSH
#   ingress {
#     from_port   = 22
#     to_port     = 22
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#   # Outbound - Allow all traffic
#   egress {
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#   tags = {
#     Name = "dev-sg"
#   }
# }

# ### creation of elasticIp ####
# ### creation of nat gateway ####
# ### creation 0f pvt-RT
# ### association pvt rt to pvt subnets ###

# # Elastic IP
# resource "aws_eip" "dev-nat-eip" {
#   tags = {
#     Name = "dev-nat-eip"
#   }
# }

# # NAT Gateway - must be in Public Subnet
# resource "aws_nat_gateway" "dev-nat-gateway" {
#   allocation_id = aws_eip.dev-nat-eip.id
#   subnet_id     = aws_subnet.private-subnet-2.id

#   tags = {
#     Name = "dev-nat-gateway"
#   }
# }

# # Private Route Table
# resource "aws_route_table" "dev-route-table-private-1" {
#   vpc_id = aws_vpc.dev.id

#   route {
#     cidr_block     = "0.0.0.0/0"
#     nat_gateway_id = aws_nat_gateway.dev-nat-gateway.id
#   }

#   tags = {
#     Name = "dev-route-table-private-1"
#   }
# }

# # Private Subnet Association
# resource "aws_route_table_association" "dev-private-1-association" {
#   subnet_id      = aws_subnet.private-subnet-2.id
#   route_table_id = aws_route_table.dev-route-table-private-1.id
# }

# resource "aws_instance" "Terraform-Instance"{
#     ami = "ami-077b05da33b42e8ba"
#     instance_type = "t2.micro"
#     subnet_id = aws_subnet.dev-public-1.id
#     vpc_security_group_ids = [ aws_security_group.dev-sg.id ]
# }




resource "aws_vpc" "dev" {
  cidr_block = var.vpc_cidr

  tags = {
    Name = var.vpc_name
  }
}

resource "aws_subnet" "public_subnet_1" {
  cidr_block        = var.public_subnet_cidr
  vpc_id            = aws_vpc.dev.id
  availability_zone = "us-east-1a"

  tags = {
    Name = var.public_subnet_name
  }
}

resource "aws_subnet" "private_subnet_2" {
  cidr_block        = var.private_subnet_cidr
  vpc_id            = aws_vpc.dev.id
  availability_zone = "us-east-1a"

  tags = {
    Name = var.private_subnet_name
  }
}

resource "aws_internet_gateway" "dev_igw" {
  vpc_id = aws_vpc.dev.id

  tags = {
    Name = var.igw_name
  }
}

resource "aws_route_table" "dev_route_table_public_1" {
  vpc_id = aws_vpc.dev.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.dev_igw.id
  }
}

resource "aws_route_table_association" "dev_public_1_association" {
  subnet_id      = aws_subnet.public_subnet_1.id
  route_table_id = aws_route_table.dev_route_table_public_1.id
}

resource "aws_security_group" "dev_sg" {
  name        = var.security_group_name
  description = "Allow HTTP and SSH inbound traffic"
  vpc_id      = aws_vpc.dev.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = var.security_group_name
  }
}

resource "aws_eip" "dev_nat_eip" {
  domain = "vpc"

  tags = {
    Name = var.nat_eip_name
  }
}

resource "aws_nat_gateway" "dev_nat_gateway" {
  allocation_id = aws_eip.dev_nat_eip.id
  subnet_id     = aws_subnet.public_subnet_1.id

  tags = {
    Name = var.nat_gateway_name
  }
}

resource "aws_route_table" "dev_route_table_private_1" {
  vpc_id = aws_vpc.dev.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.dev_nat_gateway.id
  }

  tags = {
    Name = "dev-route-table-private-1"
  }
}

resource "aws_route_table_association" "dev_private_1_association" {
  subnet_id      = aws_subnet.private_subnet_2.id
  route_table_id = aws_route_table.dev_route_table_private_1.id
}

resource "aws_instance" "Terraform_Instance" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public_subnet_1.id
  vpc_security_group_ids = [aws_security_group.dev_sg.id]

  associate_public_ip_address = true

  tags = {
    Name = var.instance_name
  }
}