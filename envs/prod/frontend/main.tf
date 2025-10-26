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
  network               = data.terraform_remote_state.network.outputs.network_name
  enable_fip            = var.enable_fip

  # NEW: Lock SSH to the environment subnet
  allowed_ssh_cidr = data.terraform_remote_state.network.outputs.network_subnet_cidr
}
