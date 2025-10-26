data "openstack_networking_network_v2" "net" {
  name = var.network
}

# Create a port on the target network, attach SG here
resource "openstack_networking_port_v2" "port" {
  name               = "${var.name}-port"
  network_id         = data.openstack_networking_network_v2.net.id
  admin_state_up     = true
  security_group_ids = [openstack_networking_secgroup_v2.sg_frontend.id]
}

resource "openstack_compute_instance_v2" "vm" {
  name        = var.name
  image_name  = var.distro
  flavor_name = var.flavor
  key_pair    = var.ssh_key_name

  # Attach via the created port
  network {
    port = openstack_networking_port_v2.port.id
  }
}

# Optional floating IP
resource "openstack_networking_floatingip_v2" "fip" {
  count = var.enable_fip ? 1 : 0
  pool  = var.ntnu_internal_network
}

# Associate FIP to the PORT (works across providers)
resource "openstack_networking_floatingip_associate_v2" "fip_assoc" {
  count       = var.enable_fip ? 1 : 0
  floating_ip = openstack_networking_floatingip_v2.fip[0].address
  port_id     = openstack_networking_port_v2.port.id
}
