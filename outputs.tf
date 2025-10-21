output "subnet_ids" {
  value = {
    frontend = module.network.frontend_subnet_id
  }
}

output "vm_ids" {
  value = {
    web = module.web_vm.instance_id
  }
}

output "vm_ips" {
  value = {
    web_fixed    = module.web_vm.fixed_ip
    web_floating = module.web_vm.floating_ip
  }
}
