terraform {
  required_version = ">= 1.17.2"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.123.1"
    }
  }
}

locals {
  repo        = "${path.module}/../../../.."
  core        = "${path.module}/${var.core_dir}"
  tf_private  = yamldecode(file("${local.repo}/metadata/config/private/terraform-private.yaml"))
  access      = yamldecode(file("${local.repo}/metadata/config/private/proxmox-access.yaml"))
  hypervisors = yamldecode(file("${local.repo}/hosts/hypervisors/proxmox-standalone-nodes.yaml"))

  provider_node = local.tf_private.provider_node
  hypervisor    = one([for h in local.hypervisors.hypervisors : h if h.name == local.provider_node])
  identity      = local.access.pve_access_targets[local.provider_node].identities[local.tf_private.identity]
}

provider "proxmox" {
  endpoint  = trimsuffix(local.hypervisor.api_url, "api2/json")
  api_token = "${local.identity.user}!${local.identity.token}=${var.proxmox_api_token_secret}"
  insecure  = false
}

# One provider per node: the nodes are standalone, not a cluster, so each
# node's API is its own provider, and a module block binds one provider
# (vms.tf has one block per node). scripts/private-tf supplies the token
# secret of every node in local.vm_nodes; other nodes get a placeholder.
locals {
  node_endpoint = { for h in local.hypervisors.hypervisors : h.name => trimsuffix(h.api_url, "api2/json") }
  node_identity = {
    for n in keys(local.node_endpoint) :
    n => try(local.access.pve_access_targets[n].identities[local.tf_private.identity], local.identity)
  }
  node_token_secret = {
    for n in keys(local.node_endpoint) :
    n => n == local.provider_node ? var.proxmox_api_token_secret : lookup(var.node_token_secrets, n, "unset")
  }
  node_api_token = {
    for n in keys(local.node_endpoint) :
    n => "${local.node_identity[n].user}!${local.node_identity[n].token}=${local.node_token_secret[n]}"
  }
}

provider "proxmox" {
  alias     = "node01"
  endpoint  = local.node_endpoint["node01"]
  api_token = local.node_api_token["node01"]
  insecure  = false
}

provider "proxmox" {
  alias     = "node02"
  endpoint  = local.node_endpoint["node02"]
  api_token = local.node_api_token["node02"]
  insecure  = false
}

provider "proxmox" {
  alias     = "node03"
  endpoint  = local.node_endpoint["node03"]
  api_token = local.node_api_token["node03"]
  insecure  = false
}
