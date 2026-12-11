

# VPC
variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "vpc_name" {
  description = "VPC name"
  type        = string
  default     = "dev-vpc"
}

# Public Subnet
variable "public_subnet_cidr" {
  description = "Public subnet CIDR"
  type        = string
  default     = "10.0.1.0/24"
}

variable "public_subnet_name" {
  description = "Public subnet name"
  type        = string
  default     = "public-subnet-1"
}

# Private Subnet
variable "private_subnet_cidr" {
  description = "Private subnet CIDR"
  type        = string
  default     = "10.0.2.0/24"
}

variable "private_subnet_name" {
  description = "Private subnet name"
  type        = string
  default     = "private-subnet-2"
}

# Availability Zone
variable "availability_zone" {
  description = "Availability zone for subnets"
  type        = string
  default     = "us-east-1a"
}

# Internet Gateway
variable "igw_name" {
  description = "Internet Gateway name"
  type        = string
  default     = "dev-igw"
}

# Route Tables
variable "public_route_table_name" {
  description = "Public route table name"
  type        = string
  default     = "dev-route-table-public-1"
}

variable "private_route_table_name" {
  description = "Private route table name"
  type        = string
  default     = "dev-route-table-private-1"
}

variable "default_route_cidr" {
  description = "Default route destination"
  type        = string
  default     = "0.0.0.0/0"
}

# Security Group
variable "security_group_name" {
  description = "Security group name"
  type        = string
  default     = "dev-sg"
}

variable "security_group_description" {
  description = "Security group description"
  type        = string
  default     = "Allow HTTP and SSH inbound traffic"
}

variable "http_port" {
  description = "HTTP port"
  type        = number
  default     = 80
}

variable "ssh_port" {
  description = "SSH port"
  type        = number
  default     = 22
}

variable "allowed_http_cidr" {
  description = "Allowed HTTP traffic"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "allowed_ssh_cidr" {
  description = "Allowed SSH traffic - replace with your public IP CIDR"
  type        = list(string)
  default     = ["YOUR_PUBLIC_IP/32"]
}

# NAT Gateway
variable "nat_eip_name" {
  description = "Elastic IP name"
  type        = string
  default     = "dev-nat-eip"
}

variable "nat_gateway_name" {
  description = "NAT Gateway name"
  type        = string
  default     = "dev-nat-gateway"
}

# EC2 Instance
variable "ami_id" {
  description = "Amazon Machine Image ID"
  type        = string
  default     = "ami-077b05da33b42e8ba"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "instance_name" {
  description = "EC2 instance name"
  type        = string
  default     = "Terraform-Instance"
}
