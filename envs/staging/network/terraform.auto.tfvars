# Must be the external (Floating IP) network name shown in Horizon
external_network_name = "ntnu-internal"

network_name         = "staging-net"
frontend_subnet_name = "staging-frontend-subnet"
frontend_cidr        = "10.20.0.0/24"
dns_nameservers      = ["1.1.1.1", "8.8.8.8"]
router_name          = "staging-router"
expose_8080          = false
