terraform {
  cloud {
    organization = "Cybersondre"
    workspaces {
      name = "staging-network"
    }
  }
}

module "network" {
  source = "./modules/network"

  network_name        = var.network_name
  network_subnet_name = var.network_subnet_name
  network_subnet_cidr = var.network_subnet_cidr
  network_router_name = var.network_router_name

  ntnu_internal_network = var.ntnu_internal_network
}

# test for pipeline
