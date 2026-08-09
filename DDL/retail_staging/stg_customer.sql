-- Generated from the retail_warehouse model. Do not edit by hand;
-- change the model and regenerate, so the two cannot drift apart.

CREATE TABLE IF NOT EXISTS `acme-analytics-prod.retail_staging.stg_customer` (
  customer_id STRING NOT NULL,
  customer_name STRING,
  email_address STRING,
  updated_at TIMESTAMP NOT NULL,
  PRIMARY KEY (customer_id) NOT ENFORCED
);
