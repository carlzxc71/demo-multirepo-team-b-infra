# team-b infra

Terraform for team-b's data resources: a resource group and a PostgreSQL
Flexible Server provisioned through the shared
[`demo-multirepo-tf-module-postgres`](https://github.com/carlzxc71/demo-multirepo-tf-module-postgres)
module, pinned by git ref.

Backup retention: 35 days. Geo-redundant backup: true.
