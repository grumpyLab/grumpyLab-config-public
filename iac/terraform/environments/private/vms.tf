# The VMs this root builds: the foundation VMs (hosts/infra/infra-vms.yaml)
# and the agent VMs (hosts/agents/agent-vms.yaml), one module block per node.
# A VM gets its node's own processor type, unless its entry there has cpu_type: {value: ..., reason: ...}.
# A running VM restarts during the apply when its type changes, so change two that stand in for each other
# in two applies (the core's technical specification, VM size classes).
locals {
  segments        = yamldecode(file("${local.repo}/metadata/networks/segments.yaml")).network_segments
  cloud_init_user = yamldecode(file("${local.repo}/metadata/config/shared/defaults/hosts.yaml")).host_defaults.ansible_user
  domain          = yamldecode(file("${local.repo}/metadata/config/shared/defaults/services.yaml"))
  size_classes    = yamldecode(file("${local.core}/metadata/virtual-machines/size-classes.yaml")).size_classes
  vm_nodes        = toset(["node01", "node02", "node03"])

  # One for expression over both files: a name in both stops plan and apply
  # ("Two different items produced the key ..."), so neither VM replaces the other.
  vms = { for vm in concat(
    [for vm in yamldecode(file("${local.repo}/hosts/infra/infra-vms.yaml")).infra_vms : merge(vm, { kind = "infra" })],
    [for vm in yamldecode(file("${local.repo}/hosts/agents/agent-vms.yaml")).agent_vms : merge(vm, { kind = "agent" })],
  ) : vm.name => vm }
  vms_by_node = {
    for n in local.vm_nodes :
    n => { for name, vm in local.vms : name => vm if vm.node == n }
  }
}

module "vm_node01" {
  source          = "${var.core_dir}/iac/terraform/modules/proxmox-vm"
  providers       = { proxmox = proxmox.node01 }
  for_each        = local.vms_by_node["node01"]
  vm_name         = each.value.name
  vm_id           = each.value.vmid
  node_name       = each.value.node
  template_image  = each.value.template_image
  cores           = local.size_classes[each.value.size_class].cores
  cpu_type        = try(each.value.cpu_type.value, null)
  memory_mb       = local.size_classes[each.value.size_class].memory_mb
  memory_min_mb   = local.size_classes[each.value.size_class].memory_min_mb
  disk_size       = local.size_classes[each.value.size_class].disk_size
  datastore_id    = each.value.datastore_id
  pool_id         = each.value.pool
  protection      = each.value.protection
  bridge          = "vmbr0"
  ipv4_address    = "${each.value.address}/${split("/", local.segments[each.value.segment].cidr)[1]}"
  ipv4_gateway    = cidrhost(local.segments[each.value.segment].cidr, 1)
  dns_servers     = []
  search_domain   = local.domain.defaults.private_domain
  cloud_init_user = local.cloud_init_user
  ssh_public_key  = var.ssh_public_key
  tags            = concat([each.value.segment, each.value.kind], each.value.roles)
  description     = "${each.value.kind == "infra" ? "Foundation" : "Agent"} VM ${each.value.fqdn}"
}

module "vm_node02" {
  source          = "${var.core_dir}/iac/terraform/modules/proxmox-vm"
  providers       = { proxmox = proxmox.node02 }
  for_each        = local.vms_by_node["node02"]
  vm_name         = each.value.name
  vm_id           = each.value.vmid
  node_name       = each.value.node
  template_image  = each.value.template_image
  cores           = local.size_classes[each.value.size_class].cores
  cpu_type        = try(each.value.cpu_type.value, null)
  memory_mb       = local.size_classes[each.value.size_class].memory_mb
  memory_min_mb   = local.size_classes[each.value.size_class].memory_min_mb
  disk_size       = local.size_classes[each.value.size_class].disk_size
  datastore_id    = each.value.datastore_id
  pool_id         = each.value.pool
  protection      = each.value.protection
  bridge          = "vmbr0"
  ipv4_address    = "${each.value.address}/${split("/", local.segments[each.value.segment].cidr)[1]}"
  ipv4_gateway    = cidrhost(local.segments[each.value.segment].cidr, 1)
  dns_servers     = []
  search_domain   = local.domain.defaults.private_domain
  cloud_init_user = local.cloud_init_user
  ssh_public_key  = var.ssh_public_key
  tags            = concat([each.value.segment, each.value.kind], each.value.roles)
  description     = "${each.value.kind == "infra" ? "Foundation" : "Agent"} VM ${each.value.fqdn}"
}

module "vm_node03" {
  source          = "${var.core_dir}/iac/terraform/modules/proxmox-vm"
  providers       = { proxmox = proxmox.node03 }
  for_each        = local.vms_by_node["node03"]
  vm_name         = each.value.name
  vm_id           = each.value.vmid
  node_name       = each.value.node
  template_image  = each.value.template_image
  cores           = local.size_classes[each.value.size_class].cores
  cpu_type        = try(each.value.cpu_type.value, null)
  memory_mb       = local.size_classes[each.value.size_class].memory_mb
  memory_min_mb   = local.size_classes[each.value.size_class].memory_min_mb
  disk_size       = local.size_classes[each.value.size_class].disk_size
  datastore_id    = each.value.datastore_id
  pool_id         = each.value.pool
  protection      = each.value.protection
  bridge          = "vmbr0"
  ipv4_address    = "${each.value.address}/${split("/", local.segments[each.value.segment].cidr)[1]}"
  ipv4_gateway    = cidrhost(local.segments[each.value.segment].cidr, 1)
  dns_servers     = []
  search_domain   = local.domain.defaults.private_domain
  cloud_init_user = local.cloud_init_user
  ssh_public_key  = var.ssh_public_key
  tags            = concat([each.value.segment, each.value.kind], each.value.roles)
  description     = "${each.value.kind == "infra" ? "Foundation" : "Agent"} VM ${each.value.fqdn}"
}
