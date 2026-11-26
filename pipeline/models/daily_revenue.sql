-- Revenue per day.
MODEL (
  name main.daily_revenue,
  kind FULL,
  grain order_date
);

SELECT o.order_date,
       CAST(SUM(i.quantity * i.unit_price) AS DECIMAL(12, 2)) AS revenue
FROM main.orders AS o
JOIN main.order_items AS i ON o.order_id = i.order_id
GROUP BY o.order_date
