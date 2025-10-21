variable "name" { type = string }
variable "image_name" { type = string }
variable "flavor_name" { type = string }
variable "ssh_key_name" { type = string }
variable "network_id" { type = string }
variable "subnet_id" { type = string }
variable "linux_sg_id" { type = string }
variable "external_network_name" { type = string }
variable "enable_fip" { type = bool }
variable "userdata" {
  type        = string
  description = "Path to a bash user-data script"
  default     = ""
}
