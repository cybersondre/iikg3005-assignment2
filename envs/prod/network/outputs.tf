output "network_name" { value = var.network_name }
output "network_subnet_name" { value = var.network_subnet_name }
output "network_subnet_cidr" { value = var.network_subnet_cidr }
output "network_router_name" { value = var.network_router_name }

# Read IDs from the module (not provider resources in this root)
output "network_id" { value = module.network.network_id }
output "subnet_id" { value = module.network.subnet_id }
