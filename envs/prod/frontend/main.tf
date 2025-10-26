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

  # IMPORTANT: use the ID (not the name) from the prod network stack
  network_id = data.terraform_remote_state.network.outputs.network_id

  # Scope SSH to the prod subnet CIDR (fixes Checkov)
  allowed_ssh_cidr = data.terraform_remote_state.network.outputs.network_subnet_cidr

  # Floating IP toggle
  enable_fip = var.enable_fip

  # Optional – only pass if you’ve declared these vars in envs/prod/frontend/variables.tf;
  # otherwise rely on module defaults.
  # distro               = var.distro
  # flavor               = var.flavor
}
