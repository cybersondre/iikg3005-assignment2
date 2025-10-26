# DELETE the data "openstack_networking_network_v2" block

# Create a dedicated port on the target network with our SG
resource "openstack_networking_port_v2" "port" {
  name               = "${var.name}-port"
  network_id         = var.network_id
  admin_state_up     = true
  security_group_ids = [openstack_networking_secgroup_v2.sg_frontend.id]
}

resource "openstack_compute_instance_v2" "vm" {
  name        = var.name
  image_name  = var.distro
  flavor_name = var.flavor
  key_pair    = var.ssh_key_name

  network {
    port = openstack_networking_port_v2.port.id
  }
}

resource "openstack_networking_floatingip_v2" "fip" {
  count = var.enable_fip ? 1 : 0
  pool  = var.ntnu_internal_network
}

resource "openstack_networking_floatingip_associate_v2" "fip_assoc" {
  count       = var.enable_fip ? 1 : 0
  floating_ip = openstack_networking_floatingip_v2.fip[0].address
  port_id     = openstack_networking_port_v2.port.id
}
