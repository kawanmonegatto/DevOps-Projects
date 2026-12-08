variable "subnet_id"         {
    description = "Output from vpc module"
    type = string
}

variable "security_group_id" {
    description = "Output from security_group module"
    type = string
}

variable "vm_instance_id" {
    description = "Output from ec2 module"
    type = string
}

variable "private_ip"        {
    description = "Private IP for the VM"
    type = string
}

variable "tag_name" {
    type = string
    default = "Terraform-Deploy"
}