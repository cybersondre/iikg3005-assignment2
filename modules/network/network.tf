resource "openstack_networking_network_v2" "network" {
  name           = var.network_name
  admin_state_up = "true"
}


resource "openstack_networking_subnet_v2" "network" {
  name        = var.network_subnet_name
  network_id  = openstack_networking_network_v2.network.id
  cidr        = var.network_subnet_cidr
  ip_version  = 4
  enable_dhcp = true
}

resource "openstack_networking_router_v2" "network" {
  name                = var.network_router_name
  admin_state_up      = true
  external_network_id = data.openstack_networking_network_v2.ntnu_internal.id
}

resource "openstack_networking_router_interface_v2" "network" {
  router_id = openstack_networking_router_v2.network.id
  subnet_id = openstack_networking_subnet_v2.network.id
}
