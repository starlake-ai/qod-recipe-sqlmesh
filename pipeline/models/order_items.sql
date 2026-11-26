MODEL (
  name main.order_items,
  kind SEED (path '../../data/order_items.csv'),
  columns (order_id INT, product TEXT, quantity INT, unit_price DECIMAL(10, 2))
);
