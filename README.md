# grumpyLab Example Configuration

An invented installation of [grumpyLab](https://github.com/grumpyLab/grumpyLab-core), complete enough to show what a configuration holds and where each part goes. Start your own from it.

**It follows the core, some way behind.** It was written from the core's invented [example lab](https://github.com/grumpyLab/grumpyLab-core/blob/main/docs/example-lab.yaml). When the core gets a new or changed setting, file, or folder, this example gets it too, but later and by a change of its own. `core.ref` names the core commit it fits. With a newer core something can be missing: the two checks below say what, and the core's documents say how to add it. Your own copy is yours to bring forward; nothing updates it.

Nothing here describes a real network: every name, address, and key is invented, and the addresses are reserved for documentation and benchmarks.

## How it fits with the core

The core holds the code and the rules; a configuration holds one installation's facts, in the same paths. You run the core with the configuration beside it. To try it with this example, you need Git and [Podman with a compose provider](https://github.com/grumpyLab/grumpyLab-core/blob/main/docs/runbooks/set-up-the-toolbox.md):

```bash
git clone https://github.com/grumpyLab/grumpyLab-core.git
git clone https://github.com/grumpyLab/grumpyLab-config-public.git
cd grumpyLab-core
git checkout "$(cat ../grumpyLab-config-public/core.ref)"   # the core commit the configuration names
export GRUMPYLAB_CONFIG_DIR="$(cd ../grumpyLab-config-public && pwd)"
scripts/toolbox-up                     # builds and starts the toolbox, with both folders in it
scripts/toolbox make config-check      # the layout: every required file there, no unknown one
scripts/toolbox make config-validate   # the values: addresses, names, and references agree
```

The checks run in the toolbox, a container that has every tool they need. With a configuration of your own, put its folder in place of `grumpyLab-config-public`.

`grumpylab-config.yaml` marks this tree `example: true`, so every command that reaches a live system refuses it. Validation and the offline checks run.

## Starting your own installation

1. Copy this tree into a **new private** repository. Don't fork it: a fork of a public repository is public too.
2. Set `example: false` in `grumpylab-config.yaml`.
3. Replace the example lab's names, addresses, and every key with your own, file by file: the example's keys are deliberately malformed, so that no server accepts them. The README files in the folders say what is where.
4. Give the toolbox your configuration's folder in place of the example's. It is recreated once, so whatever runs in it is cut off. In the core's folder:

   ```bash
   export GRUMPYLAB_CONFIG_DIR=<absolute path of your configuration>
   scripts/toolbox-up recreate
   ```

   Then run `scripts/toolbox make config-check` and `scripts/toolbox make config-validate` until both pass.
5. Leave `core.ref` as it is at first: it names the core commit that this example was checked with. Change it when you want a newer core. Check that commit out in the core, run both checks, and write its full number into `core.ref` when they pass.

What a configuration must and may contain is the core's layout list, `metadata/configuration-layout.tsv`, with the rules in its [data specification](https://github.com/grumpyLab/grumpyLab-core/blob/main/docs/specifications/data-specification.md#configuration-tree). Secrets never go in it: `.env`, keys, and Terraform state stay out of Git.

## What is where

| Folder | Holds |
|---|---|
| `grumpylab-config.yaml` | Whether this tree is an example, and which files it has that another configuration may leave out |
| `hosts/` | One file per kind of host: the hypervisors, the firewall pair, the foundation VMs, the agent VMs, the container host, the Kubernetes VMs, the storage appliance |
| `metadata/networks/` | The network segments, the gateways, resolvers, and search domain |
| `metadata/inventory/` | The Ansible inventory |
| `metadata/config/shared/` | The service catalog, defaults, and the names of the secrets |
| `metadata/config/private/` | Settings for the private side: Proxmox access and templates, the agent sandbox and hosts, DNS, the directory, certificates, backups |
| `services/dns/zones/` | The DNS zones, one file per zone |
| `iac/terraform/environments/` | The Terraform roots that build this installation's VMs, using the core's modules; `public/` for hosts at a provider (none here) |
| `metadata/config/public/`, `metadata/config/hybrid/` | Settings for services reached from the internet, or from both sides; the example's need none beyond the shared catalog |
| `hosts/public/`, `metadata/inventory/public/` | Hosts at a hosting or cloud provider and their inventory (none here) |
