output "instance_name" { value = openstack_compute_instance_v2.vm.name }
output "instance_ip" { value = try(openstack_networking_floatingip_v2.fip[0].address, null) }
output "security_group" { value = openstack_networking_secgroup_v2.sg_frontend.name }
