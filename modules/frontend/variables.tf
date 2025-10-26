variable "name" {
  type = string
}

variable "image_name" {
  type = string
}

variable "flavor_name" {
  type = string
}

variable "ssh_key_name" {
  type = string
}

variable "network_id" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "security_group_ids" {
  type    = list(string)
  default = []
}

variable "linux_sg_id" {
  type    = string
  default = ""
}

variable "port_security_enabled" {
  type    = bool
  default = true
}

variable "userdata" {
  type    = string
  default = ""
}

variable "external_network_name" {
  type = string
}

variable "enable_fip" {
  type = bool
}
