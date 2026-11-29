# Component dispatch

A cloud type is dispatched to its component on each cloud the stack declares, in each of the cloud's regions, and a platform type to its one component. `stacks/mock-dsl.yml` is the common layer and `stacks/dev/mock-dsl.yml` the dev overlay; `tfgen.yml`'s `dev` global holds the env's clouds and regions. `main.tf` and `terraform.tf` are what `tfgen --stack examples/component-dispatch/stacks/dev` writes.

| Where | What tfgen writes |
|---|---|
| `dispatch_dimensions` `cloud` and `region` | a module per declaration on every cloud and region, `module "<type>_<name>_<cloud>_<region>"`, its `source` the component's folder for the cloud and its provider the region's |
| `cloud` in the overlay | `aws` in `mock-region-1` and `mock-region-2`; `gcp`, which states no `regions`, in the env's `mock-region-3` |
| `mock/repository` | matches `scope_key_matches: "/"`, so one module, with no cloud |
| `kms_key: ref key.mock_main.arn` | the key's module on the queue module's own cloud and region |
| `source_repository: ref mock_repository.mock_app.full_name` | the platform reference rule's `module.mock_repository_mock_app.full_name` |
| `templates/provider.hcl` | a block with no `each`, written once for every cloud and region: a provider configuration per region |
