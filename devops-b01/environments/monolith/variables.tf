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