variable "vpc_id" {
    type = string
}

variable "name"   {
    type = string
}

variable "group_descript" {
  type = string
}

variable "tag_name"   {
    type = string
    default = "Terraform-Deploy"
}