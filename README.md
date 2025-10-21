# iikg3005-assignment2

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 0.14.0 |
| <a name="requirement_openstack"></a> [openstack](#requirement\_openstack) | ~> 3 |

## Providers

No providers.

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_network"></a> [network](#module\_network) | ./modules/network | n/a |
| <a name="module_web_vm"></a> [web\_vm](#module\_web\_vm) | ./modules/frontend | n/a |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_frontend_cidr"></a> [frontend\_cidr](#input\_frontend\_cidr) | Frontend subnet CIDR (e.g. 10.0.0.0/24) | `string` | n/a | yes |
| <a name="input_frontend_subnet_name"></a> [frontend\_subnet\_name](#input\_frontend\_subnet\_name) | Frontend subnet name | `string` | n/a | yes |
| <a name="input_image_name"></a> [image\_name](#input\_image\_name) | Glance image name (e.g., Debian 13 trixie) | `string` | n/a | yes |
| <a name="input_network_name"></a> [network\_name](#input\_network\_name) | Tenant network name | `string` | n/a | yes |
| <a name="input_network_router_name"></a> [network\_router\_name](#input\_network\_router\_name) | Router name | `string` | n/a | yes |
| <a name="input_ntnu_internal_network"></a> [ntnu\_internal\_network](#input\_ntnu\_internal\_network) | External network name for router gateway and FIP pool | `string` | n/a | yes |
| <a name="input_ssh_key_name"></a> [ssh\_key\_name](#input\_ssh\_key\_name) | OpenStack keypair to inject | `string` | n/a | yes |
| <a name="input_web_flavor"></a> [web\_flavor](#input\_web\_flavor) | Flavor for the web VM | `string` | n/a | yes |
| <a name="input_web_vm_name"></a> [web\_vm\_name](#input\_web\_vm\_name) | Web/frontend VM name | `string` | n/a | yes |
| <a name="input_ntnu_dns"></a> [ntnu\_dns](#input\_ntnu\_dns) | DNS servers handed out via DHCP on all subnets | `list(string)` | `[]` | no |
| <a name="input_web_enable_fip"></a> [web\_enable\_fip](#input\_web\_enable\_fip) | Whether to allocate a floating IP for the web VM | `bool` | `true` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_subnet_ids"></a> [subnet\_ids](#output\_subnet\_ids) | n/a |
| <a name="output_vm_ids"></a> [vm\_ids](#output\_vm\_ids) | n/a |
| <a name="output_vm_ips"></a> [vm\_ips](#output\_vm\_ips) | n/a |
<!-- END_TF_DOCS -->
