MODEL (
  name main.orders,
  kind SEED (path '../../data/orders.csv'),
  columns (order_id INT, customer_id INT, order_date DATE)
);
