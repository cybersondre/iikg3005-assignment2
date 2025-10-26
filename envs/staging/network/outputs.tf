# Frontend will read these via terraform_remote_state
output "network_name" { value = var.network_name }
output "network_subnet_name" { value = var.network_subnet_name }
output "network_subnet_cidr" { value = var.network_subnet_cidr }
output "network_router_name" { value = var.network_router_name }
