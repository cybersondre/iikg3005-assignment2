terraform {
  cloud {
    organization = "Cybersondre"
    workspaces {
      name = "staging-frontend"
    }
  }
}

# Pull the network name from staging-network
data "terraform_remote_state" "network" {
  backend = "remote"
  config = {
    hostname     = "app.terraform.io"
    organization = "Cybersondre"
    workspaces   = { name = "staging-network" } # <- exact name
  }
}

module "frontend" {
  source                = "./modules/frontend"
  name                  = var.name
  ssh_key_name          = var.ssh_key_name
  ntnu_internal_network = var.ntnu_internal_network

  # keep using the network_id from remote state (this part is fine)
  network_id = data.terraform_remote_state.network.outputs.network_id

  # pass the CIDR directly (no remote-state attribute)
  allowed_ssh_cidr = var.allowed_ssh_cidr

  enable_fip = var.enable_fip
  # distro / flavor: omit, module has defaults
}



# Optionally re-expose useful outputs from the module:
# output "instance_name"        { value = module.frontend.instance_name }
# output "instance_ip"          { value = module.frontend.instance_ip }
# output "instance_floating_ip" { value = module.frontend.instance_floating_ip }
