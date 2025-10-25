terraform {
  required_version = ">= 1.5.0"
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 3.0"
    }
  }
}

provider "openstack" {}

# Read the network stack’s state from PG
data "terraform_remote_state" "network" {
  backend = "pg"
  config = {
    conn_str    = var.backend_conn_str
    schema_name = "tfstate_staging_network"
  }
}

variable "backend_conn_str" {
  type        = string
  description = "PG conn string for network remote state"
}


module "web_vm" {
  source = "../../../modules/frontend"

  name         = var.web_vm_name
  image_name   = var.image_name
  flavor_name  = var.web_flavor
  ssh_key_name = var.ssh_key_name

  network_id  = data.terraform_remote_state.network.outputs.network_id
  subnet_id   = data.terraform_remote_state.network.outputs.frontend_subnet_id
  linux_sg_id = data.terraform_remote_state.network.outputs.sg_frontend_id

  external_network_name = var.ntnu_internal_network
  enable_fip            = var.web_enable_fip
  # userdata            = "${path.module}/scripts/webserver.sh"
}
