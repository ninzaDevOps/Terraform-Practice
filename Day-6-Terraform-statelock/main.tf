resource "aws_vpc" "name" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "test-vpc"
  }
}
resource "aws_subnet" "name" {
  cidr_block = "10.0.1.0/24"
  vpc_id = aws_vpc.name.id
  tags = {
    Name = "test-subnet"
  }
}

resource "aws_s3_bucket" "terraform_state" {
  bucket = "buckt-for-terraform"
}