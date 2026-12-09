module "vpc" {
  source          = "../../modules/vpc"
  vpc_cidr        = "10.0.0.0/16"
  subnet_cidr     = "10.0.1.0/24"
  av_zone         = "us-east-2a"
  route_cidr_ipv4 = "0.0.0.0/0"
  route_cidr_ipv6 = "::/0"
  tag_name        = "terraform-dev"
}

module "security-group" {
  depends_on     = [module.vpc]
  source         = "../../modules/security-group"
  name           = "allow-ssh-http-https"
  group_descript = "Web Access"
  vpc_id         = module.vpc.vpc_id
  tag_name       = "terraform-dev"
}

module "network" {
  depends_on        = [module.ec2]
  source            = "../../modules/network"
  subnet_id         = module.vpc.subnet_id
  security_group_id = module.security-group.security_group_id
  tag_name          = "terraform-dev"
  for_each          = var.server

  vm_instance_id = module.ec2[each.key].vm_instance_id
  private_ip     = each.value.private_ip
}

module "ec2" {
  source   = "../../modules/ec2"
  for_each = var.server

  hostname          = each.value.hostname
  ami               = each.value.ami
  instance_type     = each.value.instance_type
  av_zone           = each.value.av_zone
  key_name          = each.value.key_name
  subnet_id         = module.vpc.subnet_id
  security_group_id = module.security-group.security_group_id
  tag_name          = each.value.tag_name
}