resource "aws_instance" "name" {
    ami           = "ami-0b371e9137cb26847"
    instance_type = "t2.medium" 
    tags = {
        Name = "test"
    }
}
resource "aws_security_group" "dev-sg" {
   name        = "dev-sg"
   description = "Allow HTTP and SSH inbound traffic"
   vpc_id      = "vpc-00a08f2899b148d70"
   # Inbound - HTTP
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
   # Outbound - All traffic
   egress {
     from_port   = 0
     to_port     = 0
     protocol    = "-1"
     cidr_blocks = ["0.0.0.0/0"]
 }
}
