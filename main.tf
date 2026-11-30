provider "aws" {
  region = var.region
}

resource "aws_vpc" "nahde" {
  cidr_block = "10.0.0.0/16"
  tags       = { Name = "${var.name}-vpc" }
}

resource "aws_subnet" "nahde" {
  vpc_id     = aws_vpc.nahde.id
  cidr_block = "10.0.1.0/24"
  tags       = { Name = "${var.name}-subnet" }
}

resource "aws_security_group" "nahde" {
  name   = "${var.name}-sg"
  vpc_id = aws_vpc.nahde.id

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
