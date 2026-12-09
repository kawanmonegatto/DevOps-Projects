resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  tags = {
    Name = var.tag_name
  }
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id
  tags = {
    Name = var.tag_name
  }
}

resource "aws_subnet" "this" {
  depends_on              = [aws_internet_gateway.this]
  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.subnet_cidr
  availability_zone       = var.av_zone
  map_public_ip_on_launch = true
  tags = {
    Name = var.tag_name
  }
}

resource "aws_route_table" "this" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block = var.route_cidr_ipv4
    gateway_id = aws_internet_gateway.this.id
  }
  route {
    ipv6_cidr_block = var.route_cidr_ipv6
    gateway_id      = aws_internet_gateway.this.id
  }
  tags = {
    Name = var.tag_name
  }
}

resource "aws_route_table_association" "this" {
  subnet_id      = aws_subnet.this.id
  route_table_id = aws_route_table.this.id
}