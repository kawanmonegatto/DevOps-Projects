# 1 - Create a VPC
resource "aws_vpc" "dev-vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  tags = {
    Name = "terraform-dev"
  }
}

# 2 - Create a Gateway
resource "aws_internet_gateway" "dev-gw" {
  vpc_id = aws_vpc.dev-vpc.id
  tags = {
    Name = "terraform-dev"
  }
}

# 3 - Create a Custom Route Table
resource "aws_route_table" "dev-rt" {
  vpc_id = aws_vpc.dev-vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.dev-gw.id
  }
  route {
    ipv6_cidr_block = "::/0"
    gateway_id      = aws_internet_gateway.dev-gw.id
  }
  tags = {
    Name = "terraform-dev"
  }
}

# 4 - Create a Subnet
resource "aws_subnet" "devnet-1" {
  depends_on              = [aws_vpc.dev-vpc]
  vpc_id                  = aws_vpc.dev-vpc.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "sa-east-1a"
  tags = {
    Name = "terraform-dev"
  }
}

# 5 - Associate subnet with Route Table
resource "aws_route_table_association" "this" {
  subnet_id      = aws_subnet.devnet-1.id
  route_table_id = aws_route_table.dev-rt.id
}

# 6 - Create Security Group to allow ports
resource "aws_security_group" "dev-rules" {
  name        = "Allow Availability"
  description = "Allow Web Hosting"
  vpc_id      = aws_vpc.dev-vpc.id

  tags = {
    Name = "terraform-dev"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  security_group_id = aws_security_group.dev-rules.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 22
  to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "allow_http_ipv4" {
  security_group_id = aws_security_group.dev-rules.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 80
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "allow_https_ipv4" {
  security_group_id = aws_security_group.dev-rules.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
}

# resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv6" {
#   security_group_id = aws_security_group.allow_tls.id
#   cidr_ipv6         = aws_vpc.main.ipv6_cidr_block
#   ip_protocol       = "tcp"
#   from_port         = 443
#   to_port           = 443
# }

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.dev-rules.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv6" {
  security_group_id = aws_security_group.dev-rules.id
  cidr_ipv6         = "::/0"
  ip_protocol       = "-1" # Semantically equivalent to all ports
}

# 7 - Create a network interface with an ip in the subnet that was created in step 4
# resource "aws_network_interface" "dev-nic" {
#   depends_on      = [aws_instance.terra-dep]

#   subnet_id       = aws_subnet.devnet-1.id
#   private_ips     = ["10.0.1.200"]
#   security_groups = [aws_security_group.dev-rules.id]

#   attachment {
#     instance     = aws_instance.terra-dep.id
#     device_index = 1
#   }
# }

# 8 - Assign an elastic IP to the network interface created in step 7
resource "aws_eip" "server-terra-dep" {
  depends_on                = [aws_internet_gateway.dev-gw]
  domain                    = "vpc"
  instance                  = aws_instance.terra-dep.id
  associate_with_private_ip = "10.0.1.200"
}

# Create ubuntu server and install/enable apache2
resource "aws_instance" "terra-dep" {
  ami                    = "ami-0f441bd6af0596ef7"
  instance_type          = "t3.micro"
  availability_zone      = "sa-east-1a"
  key_name               = "Terraform-Key"
  private_ip             = "10.0.1.200"
  subnet_id              = aws_subnet.devnet-1.id
  vpc_security_group_ids = [aws_security_group.dev-rules.id]

  tags = {
    Name = "terraform-dev"
  }

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install apache2 -y
              systemctl start apache2
              systemctl enable apache2
              echo "your very first web server" > /var/www/html/index.html
              EOF
}

output "public_ip" {
  value = aws_eip.server-terra-dep.public_ip
}