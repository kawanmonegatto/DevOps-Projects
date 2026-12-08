resource "aws_instance" "this" {
  ami               = var.ami
  instance_type     = var.instance_type
  availability_zone = var.av_zone
  key_name          = var.key_name

  tags = { 
    Name = var.tag_name 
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