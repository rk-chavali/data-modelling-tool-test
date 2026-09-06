# DMT Example Workspace — Retail, Modelled Across Three Tiers

A reference workspace for the data modelling tool (`dmt`). One retail domain is
modelled end to end: a conceptual model, the logical model derived from it, and
the physical model that realises it across raw, staging, and mart layers. The
mappings between layers are what generate the Dataform pipelines.

[![Data Modeling](https://img.shields.io/badge/Data-Modeling-2563EB)](https://github.com/rk-chavali/data-modelling-tool-test)
[![Dataform](https://img.shields.io/badge/Dataform-4285F4?logo=googlecloud&logoColor=white)](https://cloud.google.com/dataform)
[![BigQuery](https://img.shields.io/badge/BigQuery-669DF6?logo=googlebigquery&logoColor=white)](https://cloud.google.com/bigquery)
[![License: MIT](https://img.shields.io/badge/License-MIT-22C55E.svg)](LICENSE)

This is a worked example, not a library. Clone it to see how a `dmt` workspace is
laid out before modelling your own domain.

## The three tiers

| Tier | Directory | Holds |
|------|-----------|-------|
| Conceptual | `models/retail_concept/` | Business concepts, glossary terms, subject areas, and the relationships between them |
| Logical | `models/retail_logical/` | Entities, attributes, and relationships derived from the concepts |
| Physical | `models/physical/`, `models/retail_warehouse/` | Tables and the layer-to-layer mappings that emit SQL |

Every model is plain YAML. Discovery reads meaning from file contents rather than
paths, so the directory layout can be reorganised without changing the model:

```bash
dmt reorganize --preset by-layer   # every file moves, nothing changes
```

## What the mappings produce

`models/retail_warehouse/mappings/` describes how records flow between layers:

```
raw  ->  staging            ->  mart
         stg_customer           dim_customer
         stg_order_line         dim_product
                                fct_order_line
```

Those mappings generate the Dataform project. Source declarations and assertions
are owned outright by the tool because they are pure derivations of the model.
Hand-written transformation SQL is only touched inside explicitly marked regions,
so the tool never overwrites logic a human wrote.

## Generated DDL

`DDL/` holds the SQL emitted from the physical model, split by warehouse layer:

- `DDL/retail_staging/` — `stg_customer`, `stg_order_line`
- `DDL/retail_mart/` — `dim_customer`, `dim_product`, `fct_order_line`

A conformed star schema: two dimensions and one fact at order-line grain.

## Diagrams

`diagrams/` contains diagram definitions for each tier, including the retail
conceptual view, the sales logical view, and the mart star schema.

## Configuration

`dmt.config.yaml` wires the workspace to a Dataform repository and a GCP project,
sets the layout preset and slug style, and configures lint rules. Rules can be
demoted per project while a layer is still being brought under the model:

```yaml
lint:
  strict: false
  rules:
    table/noColumns: warning
```

The GCP project and Git remote in the config are placeholders (`acme-*`). Point
them at your own before running against a real warehouse.

## License

MIT, see [LICENSE](LICENSE).
