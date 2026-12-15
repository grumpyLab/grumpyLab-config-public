# hosts/

One file per kind of host. Each says what the host is, where it runs and how it is reached; the core's playbooks, Terraform roots and checks read them.

| File | What it describes |
|---|---|
| `hypervisors/proxmox-standalone-nodes.yaml` | The Proxmox VE nodes `node01` to `node03`: API address and pinned CA, capacity, bridges and storage. Required. |
| `infra/infra-vms.yaml` | The foundation VMs `infra01` and `infra02`, which serve DNS and the directory; the private Terraform root builds them. Each VM ID is 1000 plus the last number of its address. Required. |
| `firewalls/firewall-pair.yaml` | The firewall pair `fw01a` and `fw01b`, and the gateway addresses they share. |
| `agents/agent-vms.yaml` | The VMs that agent sessions run on, `workbench01` and `workbench02`. The private Terraform root builds them, like the foundation VMs. |
| `podman/hosts.yaml` | The container host `app01`. |
