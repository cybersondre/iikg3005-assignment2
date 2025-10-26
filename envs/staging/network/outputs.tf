output "network_id" {
  value = module.network.frontend_network_id
}

output "frontend_subnet_id" {
  value = module.network.frontend_subnet_id
}

output "sg_frontend_id" {
  value = module.network.sg_frontend_id
}

output "external_network_name" {
  value = var.external_network_name
}

output "router_id" {
  value = module.network.router_id
}
