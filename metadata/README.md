# metadata/

The facts and settings that the core's tools read.

| Folder | Holds |
|---|---|
| `networks/segments.yaml` | The segments (primary, file services, private, DMZ, IoT), the firewall pair's gateways, the resolvers, and the search domain `lab.example.net`. Required. |
| `inventory/private/hosts.yml` | The Ansible inventory: groups, and each host's address. The login is `deploy`. Required. |
| `config/shared/` | The service catalog (`services.yaml`), defaults for hosts, services, DNS (`defaults/dns.yaml`), and the agent accounts (`defaults/agent-access.yaml`), and `secrets-manager-catalog.yaml`: the **names** of the secrets and their Bitwarden project, never a value. |
| `config/private/` | One file per area: `proxmox-access.yaml` (pools, roles, API identities), `proxmox-templates.yaml` (where templates are built), `agent-access.yaml` (the agents' keys and jump hosts), `agent-sandbox.yaml`, `agent-hosts.yaml`, `agent-secrets.yaml` (the names of the secrets agent sessions fetch), `ssh/known_hosts` (the host keys agents check), `ssh/agent_ssh_config` (how agents connect through the jump hosts), `operators.yaml` (people with their own login on the hosts), `certificates.yaml` (the certificates and the hosts they go to), `podman/services.yaml` (which host has each container service), `mail.yaml` (the mail hub, its provider, and who gets mail), `maintenance.yaml` (the hosts that serve together, so that a maintenance run never restarts two of them at once), `package-cache.yaml` (the package cache, and whose hosts ask it), `dns-server.yaml`, `firewall-policy.yaml` (the firewall aliases that the core compares with the firewall pair's), `ldap/directory.yaml`, `proxmox/backup-jobs.yaml`, the pinned CAs in `proxmox/ca/`, `terraform-private.yaml` (which node and identity Terraform uses), `publication.yaml` (the operator's own names, for the check of what is published), and `claude/managed-settings.json` for the agent hosts. |

Each file starts with a comment that says what it is for.
