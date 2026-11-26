-- One row per customer, customers without orders included with 0.
MODEL (
  name main.customers_enriched,
  kind FULL,
  grain customer_id
);

WITH order_totals AS (
  SELECT o.order_id, o.customer_id,
         CAST(SUM(i.quantity * i.unit_price) AS DECIMAL(12, 2)) AS order_total
  FROM main.orders AS o
  JOIN main.order_items AS i ON o.order_id = i.order_id
  GROUP BY o.order_id, o.customer_id
)
SELECT c.customer_id, c.name, c.country,
       COUNT(t.order_id) AS order_count,
       CAST(COALESCE(SUM(t.order_total), 0) AS DECIMAL(12, 2)) AS lifetime_value
FROM main.customers AS c
LEFT JOIN order_totals AS t ON c.customer_id = t.customer_id
GROUP BY c.customer_id, c.name, c.country
