# Calling modules and their variables
module "network" {
  source                = "./modules/network"
  network_name          = var.network_name
  router_name           = var.network_router_name
  external_network_name = var.ntnu_internal_network
  dns_nameservers       = var.ntnu_dns

  frontend_subnet_name = var.frontend_subnet_name
  frontend_cidr        = var.frontend_cidr
}

module "web_vm" {
  source                = "./modules/frontend"
  name                  = var.web_vm_name
  image_name            = var.image_name
  flavor_name           = var.web_flavor
  ssh_key_name          = var.ssh_key_name
  network_id            = module.network.network_id
  subnet_id             = module.network.frontend_subnet_id
  linux_sg_id           = module.network.sg_frontend_id
  external_network_name = var.ntnu_internal_network
  enable_fip            = var.web_enable_fip
  #  userdata               = "${path.module}/modules/vm/scripts/webserver.sh"
  depends_on = [module.network]
}
