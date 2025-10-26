variable "external_network_name" {
  type = string
}

variable "network_name" {
  type = string
}

variable "frontend_subnet_name" {
  type = string
}

variable "frontend_cidr" {
  type = string
}

variable "dns_nameservers" {
  type = list(string)
}

variable "router_name" {
  type = string
}

variable "expose_8080" {
  type    = bool
  default = false
}
