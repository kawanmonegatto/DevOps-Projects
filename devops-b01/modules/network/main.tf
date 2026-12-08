resource "aws_network_interface" "this" {
  subnet_id       = var.subnet_id
  private_ips     = [var.private_ip]
  security_groups = [var.security_group_id]

  attachment {
    instance     = var.vm_instance_id
    device_index = 1
  }

  tags = {
    Name = var.tag_name
  }
}

resource "aws_eip" "this" {
  domain                    = "vpc"
  network_interface         = aws_network_interface.this.id
  associate_with_private_ip = var.private_ip

  tags = {
    Name = var.tag_name
  }
}