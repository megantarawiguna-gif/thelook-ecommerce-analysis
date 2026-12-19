-- menampilakn 10 data orders
SELECT * FROM `bigquery-public-data.thelook_ecommerce.orders` 
LIMIT 10;

--menampilkan 5 data orders hanya order_id, status dan created_at
SELECT
order_id, status, created_at
FROM `bigquery-public-data.thelook_ecommerce.orders` 
LIMIT 5;

--Latihan: menampilkan id, gender, country, created_at dengan limit 25 
SELECT id, gender, country, created_at
FROM `bigquery-public-data.thelook_ecommerce.users`
LIMIT 25;

