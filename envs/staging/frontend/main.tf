terraform {
  cloud {
    organization = "Cybersondre"
    workspaces {
      name = "state-backend"
    }
  }
}

# Pull the network name from staging-network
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



# Optionally re-expose useful outputs from the module:
# output "instance_name"        { value = module.frontend.instance_name }
# output "instance_ip"          { value = module.frontend.instance_ip }
# output "instance_floating_ip" { value = module.frontend.instance_floating_ip }
