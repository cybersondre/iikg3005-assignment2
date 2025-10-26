# Look up the created network by name (from module variables)
data "openstack_networking_network_v2" "net_by_name" {
  name = var.network_name
}

# Look up the subnet by network_id + CIDR to avoid name collisions
data "openstack_networking_subnet_v2" "subnet_by_net_and_cidr" {
  network_id = data.openstack_networking_network_v2.net_by_name.id
  cidr       = var.network_subnet_cidr
}

output "network_id" {
  value = data.openstack_networking_network_v2.net_by_name.id
}

output "subnet_id" {
  value = data.openstack_networking_subnet_v2.subnet_by_net_and_cidr.id
}

output "subnet_cidr" {
  value = data.openstack_networking_subnet_v2.subnet_by_net_and_cidr.cidr
}
