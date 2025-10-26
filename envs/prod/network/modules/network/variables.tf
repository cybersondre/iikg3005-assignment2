variable "network_name" { type = string }
variable "network_subnet_name" { type = string }
variable "network_subnet_cidr" { type = string }
variable "network_router_name" { type = string }
variable "ntnu_internal_network" {
  type    = string
  default = "ntnu-internal"
}
