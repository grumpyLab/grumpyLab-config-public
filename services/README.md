# services/dns/

`config.yaml` is the octoDNS configuration: where the zones are read from and where they are rendered. `zones/` holds one file per DNS zone, in octoDNS's YAML format; the file name is the zone. `lab.example.net.yaml` is the private zone: every host, alias, and name server of the example lab. The core's DNS tooling validates it, plans changes against the servers, and seeds new servers from it.
