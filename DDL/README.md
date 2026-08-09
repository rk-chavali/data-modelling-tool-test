# retail_warehouse — generated DDL

Generated from the data model. **Do not edit these files by hand** — change the
model and regenerate, or the two will drift apart with nothing to detect it.

5 table(s), 0 with column-level security.

| Table | Layer | Partitioned by | Clustered by |
| --- | --- | --- | --- |
| `dim_customer` | mart | — | customer_id, is_current |
| `dim_product` | mart | — | — |
| `fct_order_line` | mart | order_date | customer_key, product_key |
| `stg_customer` | staging | — | — |
| `stg_order_line` | staging | — | — |
