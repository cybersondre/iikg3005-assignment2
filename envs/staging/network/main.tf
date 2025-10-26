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

  external_network_name = var.external_network_name
  network_name          = var.network_name
  frontend_subnet_name  = var.frontend_subnet_name
  frontend_cidr         = var.frontend_cidr
  dns_nameservers       = var.dns_nameservers
  router_name           = var.router_name
  expose_8080           = var.expose_8080
}
