variable "vpc_cidr" { 
    type = string
    default = "10.0.0.0/16"
}

variable "subnet_cidr" { 
    type = string
    default = "10.0.1.0/24"
}

variable "av_zone" { 
    type = string
    default = "sa-east-1a" # South America Zone
}

variable "route_cidr_ipv4" {
  type = string
  default = "0.0.0.0/0" # Redirect to all ipv4 addresses
}

variable "route_cidr_ipv6" {
  type = string
  default = "::/0" # Redirect to all ipv4 addresses
}

variable "tag_name" { 
    type = string
    default = "Terraform-Deploy"
}