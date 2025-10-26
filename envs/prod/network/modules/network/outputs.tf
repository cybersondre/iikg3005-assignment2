# modules/network/outputs.tf

# IDs straight from resources created in this module
output "network_id" {
  value = openstack_networking_network_v2.network.id
}

output "subnet_id" {
  value = openstack_networking_subnet_v2.network.id
}

output "subnet_cidr" {
  value = openstack_networking_subnet_v2.network.cidr
}
