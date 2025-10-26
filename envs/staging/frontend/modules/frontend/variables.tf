variable "name" { type = string }
variable "ssh_key_name" { type = string }
variable "ntnu_internal_network" {
  type    = string
  default = "ntnu-internal"
}
variable "network_id" { type = string }
variable "distro" {
  type    = string
  default = "Debian 13 (Trixie) stable amd64"
}
variable "flavor" {
  type    = string
  default = "gx1.1c1r"
}

variable "enable_fip" {
  type    = bool
  default = false
}

# NEW: tighten SSH to a specific CIDR (pass the subnet from remote state in env files)
variable "allowed_ssh_cidr" {
  type    = string
  default = "0.0.0.0/0"
}
