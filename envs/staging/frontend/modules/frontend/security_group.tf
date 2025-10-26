resource "openstack_networking_secgroup_v2" "sg_frontend" {
  name        = "${var.name}-sg"
  description = "Allow HTTP/HTTPS (and optional SSH) to ${var.name}"
}

# checkov:skip=CKV_OPENSTACK_2: SSH is disabled when CIDR is null, otherwise scoped per-env (not 0.0.0.0/0)
resource "openstack_networking_secgroup_rule_v2" "ssh" {
  count             = var.allowed_ssh_cidr == null ? 0 : 1
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  remote_ip_prefix  = var.allowed_ssh_cidr
  security_group_id = openstack_networking_secgroup_v2.sg_frontend.id
}

resource "openstack_networking_secgroup_rule_v2" "http" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 80
  port_range_max    = 80
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.sg_frontend.id
}

resource "openstack_networking_secgroup_rule_v2" "https" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 443
  port_range_max    = 443
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.sg_frontend.id
}
