output "instance_id" {
  value = openstack_compute_instance_v2.vm.id
}

output "fixed_ip" {
  value = openstack_compute_instance_v2.vm.network[0].fixed_ip_v4
}

output "floating_ip" {
  value = try(openstack_networking_floatingip_v2.fip[0].address, null)
}
