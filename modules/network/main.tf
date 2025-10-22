# ── External network lookup (for router gateway) ───────────────────────────────
data "openstack_networking_network_v2" "ext" {
  name = var.external_network_name
}

# ── Tenant network (frontend-only) ─────────────────────────────────────────────
resource "openstack_networking_network_v2" "net" {
  name           = var.network_name
  admin_state_up = true
}


resource "openstack_networking_subnet_v2" "frontend" {
  name            = var.frontend_subnet_name
  network_id      = openstack_networking_network_v2.net.id
  cidr            = var.frontend_cidr
  ip_version      = 4
  dns_nameservers = var.dns_nameservers
  enable_dhcp     = true
}

# ── Router and interface to frontend ───────────────────────────────────────────
resource "openstack_networking_router_v2" "router" {
  name                = var.router_name
  admin_state_up      = true
  external_network_id = data.openstack_networking_network_v2.ext.id
}

resource "openstack_networking_router_interface_v2" "router_iface_frontend" {
  router_id = openstack_networking_router_v2.router.id
  subnet_id = openstack_networking_subnet_v2.frontend.id
}

# ── Security group for FRONTEND only ───────────────────────────────────────────
resource "openstack_networking_secgroup_v2" "sg_frontend" {
  name        = "sg-frontend"
  description = "Allow SSH/HTTP/HTTPS (and optional 8080) from the internet"
}

resource "openstack_networking_secgroup_rule_v2" "frontend_http" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 80
  port_range_max    = 80
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.sg_frontend.id
}

resource "openstack_networking_secgroup_rule_v2" "frontend_https" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 443
  port_range_max    = 443
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.sg_frontend.id
}

resource "openstack_networking_secgroup_rule_v2" "frontend_8080" {
  count             = var.expose_8080 ? 1 : 0
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 8080
  port_range_max    = 8080
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.sg_frontend.id
}

resource "openstack_networking_secgroup_rule_v2" "frontend_egress_ipv4" {
  direction         = "egress"
  ethertype         = "IPv4"
  security_group_id = openstack_networking_secgroup_v2.sg_frontend.id
}

resource "openstack_networking_secgroup_rule_v2" "frontend_egress_ipv6" {
  direction         = "egress"
  ethertype         = "IPv6"
  security_group_id = openstack_networking_secgroup_v2.sg_frontend.id
}
