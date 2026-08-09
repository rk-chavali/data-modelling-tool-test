-- Generated from the retail_warehouse model. Do not edit by hand;
-- change the model and regenerate, so the two cannot drift apart.

CREATE TABLE IF NOT EXISTS `acme-analytics-prod.retail_mart.dim_product` (
  product_key INT64 NOT NULL,
  sku STRING NOT NULL,
  product_name STRING NOT NULL,
  list_price NUMERIC(18, 2),
  PRIMARY KEY (product_key) NOT ENFORCED
);
