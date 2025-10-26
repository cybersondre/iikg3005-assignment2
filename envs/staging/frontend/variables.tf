variable "name" { type = string }
variable "ssh_key_name" { type = string }
variable "enable_fip" {
  type    = bool
  default = true
}
variable "ntnu_internal_network" {
  type    = string
  default = "ntnu-internal"
}
variable "allowed_ssh_cidr" {
  type    = string
  default = "10.20.0.0/24" # staging subnet
}
