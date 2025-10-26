variable "ntnu_internal_network" {
  description = "External/uplink network name in SkyHiGh"
  type        = string
  default     = "ntnu-internal"
}

variable "network_name" {
  description = "OpenStack network name"
  type        = string
}

variable "network_subnet_name" {
  description = "Subnet name"
  type        = string
}

variable "network_subnet_cidr" {
  description = "Subnet CIDR"
  type        = string
}

variable "network_router_name" {
  description = "Router name"
  type        = string
}
