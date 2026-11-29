# Component dispatch

A cloud type is dispatched to its component on each of a stack's clouds, in each of the cloud's regions; a platform type to its one component. `tfgen.yml`'s `dev` and `prod` globals hold each env's clouds and regions. `stacks/mock-dsl.yml` is the common layer, and `stacks/dev/` and `stacks/prod/` the two stacks; `main.tf` and `terraform.tf` in each are what `tfgen --stack examples/component-dispatch/stacks/<env>` writes.

| Where | What tfgen writes |
|---|---|
| `stacks/dev`, stating no `cloud` | the env's clouds and regions: modules on `aws` in `mock-region-1` and `mock-region-2`, and on `gcp` in `mock-region-3` |
| `stacks/prod`, stating `cloud: { aws: { regions: [mock-region-5] } }` | that cloud and region alone, in place of the env's |
| `templates/regional_module.hcl`, dispatched on `cloud` and `region` | a module per declaration on every cloud and region, `module "<type>_<name>_<cloud>_<region>"`, its `source` the cloud's component and its provider the region's |
| `role`, selected by `scope_keys: [role]` before the regional block | a type global on its cloud, dispatched on `cloud` alone: `module "role_<name>_<cloud>"` |
| `values.first_region`, read in the `role` block | computed once per cloud: the stack's first region of that cloud, else the env's, whose provider the role runs with |
| `mock/repository`, selected by `scope_key_matches: "/"` | one module, with no cloud |
| `kms_key`, `reader_role` and `source_repository` in `queue` | the key on the queue's own cloud and region, the role on its cloud, and the platform's repository |
| `templates/provider.hcl` | a block with no `each`, written once for every cloud and region: a provider configuration per region |
