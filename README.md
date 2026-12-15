# grumpyLab Example Configuration

An invented installation of [grumpyLab](https://github.com/grumpyLab/grumpyLab-core), complete enough to show what a configuration holds and where each part goes. Start your own from it.

**A one-time sample.** It was written once, from the core's invented [example lab](https://github.com/grumpyLab/grumpyLab-core/blob/main/docs/example-lab.yaml), and nobody keeps it up to date. When a newer core asks for something this sample lacks, `make config-check` says what, and the core's documents say how to add it. Nothing here describes a real network: every name, address and key is invented, and the addresses are reserved for documentation and benchmarks.

## How it fits with the core

The core holds the code and the rules; a configuration holds one installation's facts, in the same paths. You run the core with the configuration beside it:

```bash
git clone https://github.com/grumpyLab/grumpyLab-core.git
git clone <your configuration>
cd grumpyLab-core
git checkout "$(cat ../<your configuration>/core.ref)"   # the core commit the configuration names
export GRUMPYLAB_CONFIG_DIR="$(cd ../<your configuration> && pwd)"
make config-check      # the layout: every required file there, no unknown one
make config-validate   # the values: addresses, names and references agree
```

`grumpylab-config.yaml` marks this tree `example: true`, so every command that reaches a live system refuses it. Validation and the offline checks run.

## Starting your own installation

1. Copy this tree into a **new private** repository. Don't fork it: a fork of a public repository is public too.
2. Set `example: false` in `grumpylab-config.yaml`, and add `core.ref` with the core commit you use.
3. Replace the example lab's names, addresses and every key with your own, file by file: the example's keys are deliberately malformed, so that no server accepts them. The README in each folder says what its files are for.
4. Run `make config-check` and `make config-validate` until both pass.

What a configuration must and may contain is the core's layout list, `metadata/configuration-layout.tsv`, with the rules in its [data specification](https://github.com/grumpyLab/grumpyLab-core/blob/main/docs/data-specification.md#configuration-tree). Secrets never go in it: `.env`, keys and Terraform state stay out of Git.

## What is where

| Folder | Holds |
|---|---|
| `grumpylab-config.yaml` | Whether this tree is an example |
| `hosts/` | One file per kind of host: the hypervisors, the firewall pair, the foundation VMs, the agent VMs, the container host |
| `metadata/networks/` | The network segments, the gateways, resolvers and search domain |
| `metadata/inventory/` | The Ansible inventory |
| `metadata/config/shared/` | The service catalog, defaults, and the names of the secrets |
| `metadata/config/private/` | Settings for the private side: Proxmox access and templates, the agent sandbox and hosts, DNS, the directory, backups |
| `services/dns/zones/` | The DNS zones, one file per zone |
| `iac/terraform/environments/` | The Terraform roots that build this installation's VMs, using the core's modules; `public/` for hosts at a provider (none here) |
| `metadata/config/public/`, `metadata/config/hybrid/` | Settings for services reached from the internet, or from both sides; the example's need none beyond the shared catalog |
| `hosts/public/`, `metadata/inventory/public/` | Hosts at a hosting or cloud provider and their inventory (none here) |
