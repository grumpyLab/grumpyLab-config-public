# metadata/

The facts and settings that the core's tools read.

| Folder | Holds |
|---|---|
| `networks/segments.yaml` | The segments (primary, file services, private, DMZ, IoT), the firewall pair's gateways, the resolvers and the search domain `lab.example.net`. Required. |
| `inventory/private/hosts.yml` | The Ansible inventory: groups, and each host's address. The login is `deploy`. Required. |
| `config/shared/` | The service catalog (`services.yaml`), defaults for hosts, services, DNS (`defaults/dns.yaml`) and the agent accounts (`defaults/agent-access.yaml`), and `secrets-manager-catalog.yaml`: the **names** of the secrets and their Bitwarden project, never a value. |
| `config/private/` | One file per area: `proxmox-access.yaml` (pools, roles, API identities), `proxmox-templates.yaml` (where templates are built), `agent-access.yaml` (the agents' keys and jump hosts), `agent-sandbox.yaml`, `agent-hosts.yaml`, `agent-secrets.yaml` (the names of the secrets agent sessions fetch), `ssh/known_hosts` (the host keys agents check), `dns-server.yaml`, `ldap/directory.yaml`, `proxmox/backup-jobs.yaml`, the pinned CAs in `proxmox/ca/`, and `claude/managed-settings.json` for the agent hosts. |

Each file starts with a comment that says what it is for.
