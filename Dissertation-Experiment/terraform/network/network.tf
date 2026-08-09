provider "aws" {
  region = "eu-west-2"
}

resource "aws_vpc" "test_vpc" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_security_group" "insecure_sg" {
  name        = "insecure-security-group"
  description = "Security group with unrestricted SSH access"
  vpc_id      = aws_vpc.test_vpc.id

  ingress {
    description = "Allow SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Healthcare-Insecure-Security-Group"
  }
}