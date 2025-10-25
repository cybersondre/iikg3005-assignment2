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

terraform {
  cloud {

    organization = "Cybersondre"

    workspaces {
      name = "state-backend"
    }
  }
}

module "network" {
  source = "../../../modules/network"

  network_name          = var.network_name
  router_name           = var.network_router_name
  external_network_name = var.ntnu_internal_network
  dns_nameservers       = var.ntnu_dns

  frontend_subnet_name = var.frontend_subnet_name
  frontend_cidr        = var.frontend_cidr
}
