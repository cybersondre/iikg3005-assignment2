variable "web_vm_name" { type = string }
variable "image_name" { type = string }
variable "web_flavor" { type = string }
variable "ssh_key_name" { type = string }
variable "ntnu_internal_network" { type = string }
variable "web_enable_fip" { type = bool }
variable "backend_conn_str" {
  type        = string
  description = "PostgreSQL connection string for remote state"

}
