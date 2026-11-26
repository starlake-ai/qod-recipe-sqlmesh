MODEL (
  name main.customers,
  kind SEED (path '../../data/customers.csv'),
  columns (customer_id INT, name TEXT, country TEXT, signup_date DATE)
);
