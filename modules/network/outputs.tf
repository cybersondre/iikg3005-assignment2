output "frontend_network_id" {
  value = openstack_networking_network_v2.net.id
}

output "frontend_subnet_id" {
  value = openstack_networking_subnet_v2.frontend.id
}

output "sg_frontend_id" {
  value = openstack_networking_secgroup_v2.sg_frontend.id
}

output "external_network_name" {
  value = var.external_network_name
}

output "router_id" {
  value = openstack_networking_router_v2.router.id
}
