terraform {
  cloud {
    organization = "Cybersondre"
    workspaces {
      name = "state-backend"
    }
  }
}

# Pull the network name from prod-network
data "terraform_remote_state" "network" {
  backend = "remote"
  config = {
    organization = "Cybersondre"
    workspaces   = { name = "state-backend" }
  }
}

module "frontend" {
  source = "../../../modules/frontend"

  name                  = var.name
  ssh_key_name          = var.ssh_key_name
  ntnu_internal_network = var.ntnu_internal_network

  # CHANGED: use the ID provided by network stack
  network_id = data.terraform_remote_state.network.outputs.network_id

  enable_fip = var.enable_fip

  # SSH scope - from network stack output you just added
  allowed_ssh_cidr = data.terraform_remote_state.network.outputs.network_subnet_cidr

  # (optional) you may omit these since module has defaults
  # distro               = var.distro
  # flavor               = var.flavor
}
