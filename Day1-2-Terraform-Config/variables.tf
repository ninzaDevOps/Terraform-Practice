variable "cidr" {
  description = "The CIDR block for the VPC"
  default = "10.0.0.0/16"
  type=string
}
variable "name" {
  description = "The name of the VPC"
  default = "my-vpc"
  type=string
}

variable "subnet_cidr" {
  description = "The CIDR block for the subnet"
  default = "10.0.1.0/24"
  type=string
}

variable "subnet_name" {
  description = "The name of the subnet"
  default = "my-subnet"
  type=string
}