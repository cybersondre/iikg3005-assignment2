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

data "terraform_remote_state" "network" {
  backend = "remote"
  config = {
    organization = "Cybersondre"
    workspaces = {
      name = "state-backend"
    }
  }
}

module "web_vm" {
  source = "../../../modules/frontend"

  name         = var.web_vm_name
  image_name   = var.image_name
  flavor_name  = var.web_flavor
  ssh_key_name = var.ssh_key_name

  network_id            = data.terraform_remote_state.network.outputs.network_id
  subnet_id             = data.terraform_remote_state.network.outputs.frontend_subnet_id
  security_group_ids    = [data.terraform_remote_state.network.outputs.sg_frontend_id]
  external_network_name = data.terraform_remote_state.network.outputs.external_network_name
  enable_fip            = var.web_enable_fip
}
