-- Generated from the retail_warehouse model. Do not edit by hand;
-- change the model and regenerate, so the two cannot drift apart.

CREATE TABLE IF NOT EXISTS `acme-analytics-prod.retail_staging.stg_order_line` (
  order_id STRING NOT NULL,
  line_num INT64 NOT NULL,
  customer_id STRING NOT NULL,
  sku STRING NOT NULL,
  order_date DATE NOT NULL,
  quantity INT64,
  unit_price NUMERIC(18, 2),
  PRIMARY KEY (order_id, line_num) NOT ENFORCED
);
