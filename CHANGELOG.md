# Changelog

## Unreleased

## v0.3.2 — 2026-12-05

- Distribution
  - The Linux binaries are statically linked against musl, so they run whatever the host's glibc.

## v0.3.1 — 2026-12-01

- Generation
  - Component dispatch: a block's `dispatch_dimensions` write each declaration once for every combination of the dimensions' values, and its template, the references written in it and the `values` they read can read the combination as `dispatch.<name>`.
  - `scope_key_matches` selects a block's declarations, and a reference rule's references, by a pattern on the scope key.
- Templates
  - `each.delimiter_mapped_scope_key` and `reference.delimiter_mapped_scope_key`: the scope key with its delimiters mapped by the DSL definition's `qualified_name_delimiter_mapping`, the form a Terraform label takes.
- Refs
  - `[<integer>]` reads an item of a list, such as `tfgen[stack.env].regions[0]`.

## v0.3.0 — 2026-11-27

- Schemas
  - A document's schema is found and read by the YAML DSL standard's schema resolution: a schema not there moves the search on, and an S3 object is read with the AWS SDK, without the `aws` command.
  - A warning from finding a schema is placed where the schema was named.
  - A schema cache entry that cannot be saved or dropped is reported as a warning.

### Breaking

- Schemas
  - To read a schema from a private S3 bucket, add `yaml_dsl_machine_credentials=true` to its URL. Without it, tfgen no longer uses local AWS credentials, and the bucket refuses the read.

## v0.2.0 — 2026-11-26

- Generation
  - A loop body's key that reads no loop variable is reported as a warning, through yaml-dsl-compiler 0.2.1.
  - A deferred key is written as the expression it reads: a reference in parentheses, and text holding a reference as an interpolated string.
  - `fn.format`'s `%D` writes its operand with each `-` as `_`.

## v0.1.4 — 2026-11-25

- Stacks
  - A directory holding a `.tgskip` file, and everything under it, holds no stack.

## v0.1.3 — 2026-11-23

- Output
  - When another tool captures a report, the report keeps its color through the `CLICOLOR_FORCE` environment variable and fits its width through the `COLUMNS` environment variable.

### Fixed

- Generation
  - A declaration whose merge is left for Terraform keeps the field its key sets, as one of the merge's own fields, through yaml-dsl-compiler 0.1.9.

## v0.1.2 — 2026-11-19

- Generation
  - A loop over a value known only at plan, such as a reference, is written as a `for` expression.

## v0.1.1 — 2026-11-13

### Fixed

- Schemas
  - Stacks generated at once that read the same schema URL fetch it once and read its kept copy.

## v0.1.0 — 2026-11-10

- Generation
  - A document a schema rejects falls back to the generator's remote schemas, `validation_fallback_to_remote_schemas` in `tfgen.yml` 1.4.
  - An unknown field, in a document or in `tfgen.yml`, reads `` `name` is not defined in the schema ``, with no label, and a warning's carets and label are yellow.
  - Validation follows yaml-dsl-compiler 0.1.7: a merge base key's content and a merge with content not known require no field, an alternative beside a value not known yet is reported when every form fails regardless of it, dependency messages gather every part's needs, schema notes are verbatim, and an unloadable schema is reported in the standard's words.

## v0.0.10 — 2026-11-08

- Command line
  - Errors are drawn by the YAML DSL standard's diagnostic renderer, a schema note shown as `= [schema]`.
- Generation
  - An unknown field or item beside a reference, a call or a template is an error, unless the schema could read it through a branch that reads that value.

## v0.0.9 — 2026-11-06

- Generation
  - The schema `--schema` or `TFGEN_SCHEMA` names has its refs filled for each stack, as the generator's `schema` list does.

## v0.0.8 — 2026-11-06

- Schemas
  - `schemas/yaml-dsl.yml` defines `tfgen.yml` as a YAML DSL, for a repo's `yaml-dsl.yml` to copy.
  - `tfgen.yml` 1.3's schema publishes `fn.format` in its `x-yaml-dsl-functions` table.

## v0.0.7 — 2026-11-06

- Schemas
  - `tfgen.yml` 1.2 takes a `first: declaration` value: its `value` written for the first declaration of a scope, else its `default`.

## v0.0.6 — 2026-11-02

- Generation
  - A stack directory holding no document of a DSL compiles its common layer alone, as an overlay holding no documents, through yaml-dsl-compiler 0.1.5.

## v0.0.5 — 2026-11-02

- Generation
  - Writes HCL indented as `terraform fmt` indents it, through yaml-dsl-compiler 0.1.3.
- Schemas
  - `tfgen.yml` 1.1 takes `performance.schema_cache_capacity`, how many schemas the schema cache keeps, the least recently used dropped first.
  - The schema cache is kept in the cache folder's `tfgen/schema-cache`.

## v0.0.4 — 2026-11-01

- Schemas
  - A schema URL is read without credentials first, and with the machine's credentials only where it carries `yaml_dsl_machine_credentials=true` and that read is refused; a link to a GitHub release's `latest` or through `www.github.com` is read the same way, and a link no credential reads is reported as a missing release or asset, an unseen repository or a refused credential.

## v0.0.3 — 2026-11-01

- Generation
  - Reads `yaml-dsl.yml` up to v1.2, through yaml-dsl-compiler 0.1.2 and yaml-dsl-spec 0.1.4.
  - Validates a document by its DSL's `validator` block: `merge_base_keys`, `allow_quoted_values` and requiredness markers read, and each problem worded as the YAML DSL editor words it.
  - A `tfgen.yml` problem is worded as a document's is: `` `key` is required ``, `` `key` is not a field of … ``, `` `version` must be one of … ``, `` `each` must be string ``.

## v0.0.2 — 2026-11-01

- Release
  - darwin binaries are built on macOS, linked against the macOS SDK.

## v0.0.1 — 2026-11-01

- Generation
  - `tfgen.yml` states its format, `version: "1"` or `"1.0"`; each release attaches its JSON Schema, every minor's and each major's as its newest minor.
  - Examples of both module layouts: one module at one pin, and a module per component.
  - Reads `yaml-dsl.yml` through yaml-dsl-spec: a definition is validated, every problem reported at its field.
  - Compiles each stack's documents by its DSL's generator, through templates, in the document's order.
  - Writes the templates a stack names, and the providers they require.
  - Deletes the files a stack no longer produces.
  - Finds a document's schema by its modeline, then the generator's `schema` list of paths, path patterns and URLs, and hands it to the compiler.
  - Reads private schema links with the machine's credentials: GitHub release assets with `GH_TOKEN`, `GITHUB_TOKEN` or the `gh` login, `s3://` objects through the AWS command line, as the role an `assume_role` parameter names where it names one, other hosts with `.netrc`.
- Command line
  - `tfgen` generates every stack of the repo; `--stack` names one, repeatable.
  - `--version` and `-v` print the release, or `dev` for a local build.
  - `tfgen completion bash | zsh | fish` prints the shell's completion script; `--stack` completes to the repo's stacks, `--schema` to its DSL ids, then paths.
  - Installs with Homebrew, `brew install litebitus/tap/tfgen`, with completion for each shell.
  - Lists each changed stack's files as `terramate generate` does, then how many of the stacks compared changed.
  - `--schema` and `TFGEN_SCHEMA` name a DSL's schema for one run, ahead of its documents' modelines.
  - Reports errors as a compiler does, with the source around them, in color on a terminal, divided to its width; `--color` and `--no-color` decide it.
  - Checks templates' `each` and `reference` refs when the config is read.
