# iac/terraform/environments/

The Terraform roots of this installation: `private` builds the foundation VMs (`hosts/infra/infra-vms.yaml`) and the agent VMs (`hosts/agents/agent-vms.yaml`), one module block per node because each standalone node is its own provider, and `agent-sandbox` the agent sandbox host. They use the core's modules, found through `TF_VAR_core_dir`. Their state never enters Git; the lock files do.
