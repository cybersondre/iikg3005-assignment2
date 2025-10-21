variable "network_name" { type = string }
variable "router_name" { type = string }
variable "external_network_name" { type = string }
variable "dns_nameservers" {
  type    = list(string)
  default = []
}

variable "frontend_subnet_name" { type = string }
variable "frontend_cidr" { type = string }

variable "expose_8080" {
  description = "Whether to open TCP/8080"
  type        = bool
  default     = false
}
