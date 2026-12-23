variable "region" {
  default = "us-east-1"
}

variable "vpc_cidr" {
    description = "CIDR block for vpc"
    type = string
    default = ""
}

variable "subnet_cidr" {
   description = "CIDR block for subnet"
    type = string
    default = ""
}

