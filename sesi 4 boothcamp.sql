--1. Keluarkan order_id, status, num_of_item, created at dari tabel orders yang statusnya selain complete
SELECT order_id, status, num_of_item, created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status != 'Complete'

--2. ambil total item lebih dari 20000
SELECT status,
COUNT (*) AS total_orders, SUM(num_of_item) AS total_items
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY status
HAVING SUM(num_of_item) > 20000 AND status != 'Complete' 
ORDER BY total_orders DESC;

--Total item > 15000 degan period data (created_at) selama tahun 2026
SELECT status,
COUNT(*) AS total_orders,
SUM(num_of_item) AS total_items
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at >= '2026-01-01' AND created_at < '2027-01-01'
GROUP BY status
HAVING SUM(num_of_item) > 15000
ORDER BY total_items DESC;

--Ambil status cancelled dan complete tapi selain gender female (F) dengan menggunakan IN dan NO IN
SELECT status, order_id, num_of_item, gender
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status IN ('Cancelled', 'Complete') AND gender NOT IN ('F');

--1.Ambil num_of_item range 1 sampai 3
SELECT order_id, created_at, num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE num_of_item BETWEEN 1 AND 3;

--2.Ambil num_of_item selain range 2 sampai 4
SELECT order_id, created_at, num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE num_of_item NOT BETWEEN 2 AND 4;

--mengambil nama produk yang ada 'shirt'nya baik di awal maupun di akhir
SELECT id, name
FROM bigquery-public-data.thelook_ecommerce.products
WHERE LOWER(name) LIKE '%shirt%';

--mengambil nama produk yang diakhiri shirt (persen ada di awal kata)
SELECT id, name
FROM bigquery-public-data.thelook_ecommerce.products
WHERE LOWER(name) LIKE '%shirt';

--mengambil nama produk yang diawali dress (persen ada di akhir kata)
SELECT id, name
FROM bigquery-public-data.thelook_ecommerce.products
WHERE LOWER(name) LIKE 'dress%';


SELECT order_id, shipped_at,
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE shipped_at IS NULL;

SELECT order_id, status, num_of_item,
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE NOT status = 'Complete';

SELECT order_id, status, num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status NOT IN ('Complete', 'Cancelled');