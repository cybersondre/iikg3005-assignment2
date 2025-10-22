data "openstack_images_image_v2" "image" {
  name        = var.image_name
  most_recent = true
}

data "openstack_compute_flavor_v2" "flavor" {
  name = var.flavor_name
}


data "openstack_compute_keypair_v2" "key" {
  name = var.ssh_key_name
}

resource "openstack_networking_port_v2" "port" {
  name       = "${var.name}-port"
  network_id = var.network_id

  fixed_ip {
    subnet_id = var.subnet_id
  }

  security_group_ids = [var.linux_sg_id]
}

resource "openstack_compute_instance_v2" "vm" {
  name      = var.name
  image_id  = data.openstack_images_image_v2.image.id
  flavor_id = data.openstack_compute_flavor_v2.flavor.id
  key_pair  = data.openstack_compute_keypair_v2.key.name

  user_data = var.userdata != "" ? file(var.userdata) : null
  network { port = openstack_networking_port_v2.port.id }
}

resource "openstack_networking_floatingip_v2" "fip" {
  count = var.enable_fip ? 1 : 0
  pool  = var.external_network_name
}

resource "openstack_networking_floatingip_associate_v2" "fip_assoc" {
  count       = var.enable_fip ? 1 : 0
  floating_ip = openstack_networking_floatingip_v2.fip[0].address
  port_id     = openstack_networking_port_v2.port.id
}
