data "tfe_outputs" "network" {
  organization = "Cybersondre"
  workspace    = "staging-network"
}

module "frontend" {
  source                = "./modules/frontend"
  name                  = var.name
  ssh_key_name          = var.ssh_key_name
  ntnu_internal_network = var.ntnu_internal_network

  # Use tfe_outputs values
  network_id       = data.tfe_outputs.network.values["network_id"]
  allowed_ssh_cidr = var.allowed_ssh_cidr
  enable_fip       = var.enable_fip
}
