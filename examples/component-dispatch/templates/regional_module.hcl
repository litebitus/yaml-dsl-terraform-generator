module "{{each.delimiter_mapped_scope_key}}_{{each.name}}_{{dispatch.cloud}}_{{dispatch.region}}" {
  source    = "registry.example.com/mock-org/components/mock//{{each.scope_key}}/{{dispatch.cloud}}"
  version   = local.modules_version
  providers = { {{dispatch.cloud}} = {{dispatch.cloud}}.{{dispatch.region}} }
  config    = {{each.value}}
}
