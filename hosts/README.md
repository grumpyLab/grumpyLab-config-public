# hosts/

One file per kind of host. Each says what the host is, where it runs, and how it is reached; the core's playbooks, Terraform roots, and checks read them.

| File | What it describes |
|---|---|
| `hypervisors/proxmox-standalone-nodes.yaml` | The Proxmox VE nodes `node01` to `node03`: API address and pinned CA, capacity, bridges, and storage. Required. |
| `infra/infra-vms.yaml` | The foundation VMs `infra01` and `infra02`, which serve DNS and the directory; the private Terraform root builds them. Each VM ID is 1000 plus the last number of its address. Required. |
| `infra/infra-physical.yaml` | The physical host `dmz-dns01`, a DNS secondary in the DMZ. Terraform doesn't build it. |
| `firewalls/firewall-pair.yaml` | The firewall pair `fw01a` and `fw01b`, and the gateway addresses they share. |
| `agents/agent-vms.yaml` | The VMs that agent sessions run on, `workbench01` and `workbench02`. The private Terraform root builds them, like the foundation VMs. |
| `podman/hosts.yaml` | The container host `app01`. |
| `kubernetes/nodes.yaml` | The Kubernetes VMs `kube-cp01`, `kube-wk01`, and `kube-wk02`. No Terraform root builds them yet. |
| `storage/nfs-server.yaml` | The storage appliance `nas01`, its NFS exports, and the containers' two shares. The core compares it with this file; `make storage-shares` makes those two, and nothing else there is changed. |

Each host also carries what is needed to run it: owner, location, how its health is checked, where its logs and metrics go, how it comes back after a loss (`backup_posture`), and its runbook, a path in the core. The [data specification](https://github.com/grumpyLab/grumpyLab-core/blob/main/docs/specifications/data-specification.md#required-host-and-service-properties) explains the properties.
