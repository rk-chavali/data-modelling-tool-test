-- Generated from the retail_warehouse model. Do not edit by hand;
-- change the model and regenerate, so the two cannot drift apart.
-- Type 2 customer dimension. One row per customer per period of validity.

CREATE TABLE IF NOT EXISTS `acme-analytics-prod.retail_mart.dim_customer` (
  customer_key INT64 NOT NULL OPTIONS(description = "FARM_FINGERPRINT of customer_id and valid_from."),
  customer_id STRING NOT NULL,
  customer_name STRING,
  email_address STRING,
  valid_from TIMESTAMP NOT NULL,
  valid_to TIMESTAMP,
  is_current BOOL NOT NULL,
  change_hash STRING OPTIONS(description = "Hash of tracked columns, used to detect a genuine change."),
  new_column STRING,
  PRIMARY KEY (customer_key) NOT ENFORCED
)
CLUSTER BY customer_id, is_current
OPTIONS(
  description = "Type 2 customer dimension. One row per customer per period of validity.",
  labels = [("layer", "mart"), ("contains_pii", "true")]
);
