# Provider settings
variable "ntnu_internal_network" {
  description = "External network name for router gateway and FIP pool"
  type        = string
}

variable "ntnu_dns" {
  description = "DNS servers handed out via DHCP on all subnets"
  type        = list(string)
  default     = []
}

# Network and router
variable "network_name" {
  description = "Tenant network name"
  type        = string
}

variable "network_router_name" {
  description = "Router name"
  type        = string
}

# 3 Subnets
variable "frontend_subnet_name" {
  description = "Frontend subnet name"
  type        = string
}
variable "frontend_cidr" {
  description = "Frontend subnet CIDR (e.g. 10.0.0.0/24)"
  type        = string
}

# Image and keypair
variable "image_name" {
  description = "Glance image name (e.g., Debian 13 trixie)"
  type        = string
}

variable "ssh_key_name" {
  description = "OpenStack keypair to inject"
  type        = string
}

# Webserver VM
variable "web_vm_name" {
  description = "Web/frontend VM name"
  type        = string
}

variable "web_flavor" {
  description = "Flavor for the web VM"
  type        = string
}

variable "web_enable_fip" {
  description = "Whether to allocate a floating IP for the web VM"
  type        = bool
  default     = true
}
