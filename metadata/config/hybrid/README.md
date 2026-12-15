# metadata/config/hybrid/

The hybrid scope: settings for services that people reach both from inside the lab and from the internet, with a private and a public name. Such a service has `exposure: hybrid` in `metadata/config/shared/services.yaml`; what differs between its two faces goes here, what they share stays in the shared defaults.

In the example lab `grafana` is hybrid; the shared catalog says all it needs, so this folder holds only this README.
