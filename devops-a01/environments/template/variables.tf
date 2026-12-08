variable "ssh_public_key" {
  type = string
  sensitive = true
}

variable "base_image_url" {
  type    = string
}

variable "network" {
  type = object({
    name        = string
    ip_address  = string
    netmask     = string
    dhcp_start  = string
    dhcp_end    = string
    forward     = string
    bridge_name = optional(string)
  })
}

variable "servers" {
  type = map(object({
    memory    = number
    vcpu      = number
    disk_size = number
    user_name = string
    gecos     = string
    groups    = list(string)
    hostname  = string
  }))
}