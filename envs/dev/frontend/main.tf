terraform {
  required_version = ">= 1.5.0"

  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 3.0"
    }
  }
}

# read the local state file produced by the dev/network stack
data "terraform_remote_state" "network" {
  backend = "local"
  config = {
    path = "${path.module}/../network/terraform.tfstate"
  }
}

module "web_vm" {
  source = "../../../modules/frontend"

  name         = var.web_vm_name
  image_name   = var.image_name
  flavor_name  = var.web_flavor
  ssh_key_name = var.ssh_key_name

  network_id  = data.terraform_remote_state.network.outputs.network_id
  subnet_id   = data.terraform_remote_state.network.outputs.frontend_subnet_id
  linux_sg_id = data.terraform_remote_state.network.outputs.sg_frontend_id

  external_network_name = var.ntnu_internal_network
  enable_fip            = var.web_enable_fip
  # userdata            = "${path.module}/scripts/webserver.sh"
}
