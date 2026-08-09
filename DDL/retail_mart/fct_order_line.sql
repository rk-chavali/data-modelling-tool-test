-- Generated from the retail_warehouse model. Do not edit by hand;
-- change the model and regenerate, so the two cannot drift apart.
-- Transaction-grain fact. One row per product per order.

CREATE TABLE IF NOT EXISTS `acme-analytics-prod.retail_mart.fct_order_line` (
  order_line_key INT64 NOT NULL,
  order_id STRING NOT NULL OPTIONS(description = "Degenerate dimension — the order number itself carries the meaning."),
  line_num INT64 NOT NULL,
  customer_key INT64,
  product_key INT64,
  order_date DATE NOT NULL,
  quantity INT64,
  unit_price NUMERIC(18, 2),
  line_amount NUMERIC(18, 2),
  PRIMARY KEY (order_line_key) NOT ENFORCED,
  CONSTRAINT fk_fol_customer FOREIGN KEY (customer_key) REFERENCES `acme-analytics-prod.retail_mart.dim_customer` (customer_key) NOT ENFORCED,
  CONSTRAINT fk_fol_product FOREIGN KEY (product_key) REFERENCES `acme-analytics-prod.retail_mart.dim_product` (product_key) NOT ENFORCED
)
PARTITION BY order_date
CLUSTER BY customer_key, product_key
OPTIONS(
  description = "Transaction-grain fact. One row per product per order.",
  require_partition_filter = TRUE
);
