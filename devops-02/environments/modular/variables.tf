variable "my-access-key" {
  type        = string
  sensitive   = true
  description = "Chave de acesso do projeto AWS"
}

variable "my-secret-key" {
  type        = string
  sensitive   = true
  description = "Secret Key do projeto AWS"
}

variable "server" {
  type = map(object({
    ami           = string
    instance_type = string
    av_zone       = string
    key_name      = string
    tag_name      = string
    private_ip    = string
  }))
}

variable "security_group_id" {
  type = string
}

variable "vm_instance_id" {
  type = list(string)
}