variable "name" {
  description = "Base name for the frontend VM"
  type        = string
}

variable "ssh_key_name" {
  description = "Existing keypair name in SkyHiGh"
  type        = string
}

variable "ntnu_internal_network" {
  description = "External network (uplink) in SkyHiGh"
  type        = string
  default     = "ntnu-internal"
}

variable "enable_fip" {
  description = "Attach floating IP"
  type        = bool
  default     = true
}

# Uncomment to override module defaults:
# variable "distro" { type = string, default = "Debian 13 (Trixie) stable amd64" }
# variable "flavor" { type = string, default = "gx1.1c1r" }
