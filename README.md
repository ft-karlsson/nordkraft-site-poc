# nordkraft-site-poc

The values of Nordkraft's own installations on UpCloud. The code that builds
them is `nordkraft-deploy`; this repo only says what to build.

| Directory | What it is |
|---|---|
| `scratch/` | built from nothing, tested and destroyed. Costs only while it runs |
| `playground/` | "nordkraft-upcloud-playground": built once and kept up, the installation Papertrail builds against. Runs the released binaries (`nordkraft_source: release`, `nordkraft_version` in `vars.yml`); `make backup` dumps the controller database into `out/backups` |

Both expect `nordkraft-deploy` and `nordkraft-io-garage-cloud` as sibling
checkouts, and `UPCLOUD_TOKEN` in the environment.

```
cd scratch
make doctor            tools, token, source
make plans             UpCloud's plan names
make init up           create the servers
make configure         install and configure them
make verify            only the checks
make destroy           remove everything again
make backup            dump the controller database over SSH into out/backups
```

`out/` holds what a run produces and is never committed: the inventory, the
test users' WireGuard keys, their client configurations and `last.log`.

No customer data belongs on either installation.
