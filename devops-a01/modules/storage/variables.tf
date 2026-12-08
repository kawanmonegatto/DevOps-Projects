variable "pool_name" {
  type = string
  default = "default"
}

variable "pool_path" {
  type = string
  default = "/var/lib/libvirt/images/"
}

variable "base_volume_name" {
  type = string
}

variable "base_image_url" {
  type = string
  default = "https://cloud-images.ubuntu.com/releases/resolute/release/ubuntu-26.04-server-cloudimg-amd64.img"
}

variable "vm_volume_name" {
  type = string
  default = "default"
}

variable "vm_capacity" {
  type    = number
  default = 21474836480 # 20 GB in bytes
}