variable "my_access_key" {
  type        = string
  sensitive   = true
  description = "Chave de acesso do projeto AWS"
}

variable "my_secret_key" {
  type        = string
  sensitive   = true
  description = "Secret Key do projeto AWS"
}

variable "server" {
  type = map(object({
    hostname      = string
    ami           = string
    instance_type = string
    av_zone       = string
    key_name      = string
    private_ip    = string
    tag_name      = string
  }))
}