resource "aws_vpc" "mine" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "mine-vpc"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.mine.id
}
