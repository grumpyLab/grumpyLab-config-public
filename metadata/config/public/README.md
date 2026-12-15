# metadata/config/public/

The public scope: settings for services that people reach from the internet, under the public domain (`example.net` in the example lab). A service's `exposure` in `metadata/config/shared/services.yaml` says which scope it belongs to; only services with `exposure: public` or `hybrid` get settings here.

In the example lab `status` is public; the shared catalog says all it needs, so this folder holds only this README. A public service whose settings differ from the shared defaults gets one file here. Nothing secret belongs here either: secrets stay in the secrets manager.
