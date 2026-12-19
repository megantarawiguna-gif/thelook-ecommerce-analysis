SELECT order_id, status, created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status = 'Complete'
LIMIT 10;

SELECT *
FROM `bigquery-public-data.thelook_ecommerce.users`
LIMIT 20;

SELECT order_id, status, created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
--WHERE UPPER(STATUS) = 'COMPLETE'
WHERE LOWER(status) = 'complete'
ORDER BY created_at DESC
LIMIT 10;

-- tugas 1
SELECT order_id, status, created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status IN ('Cancelled', 'Processing')
LIMIT 10;

--tugas 2
SELECT order_id, status, created_at, num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
where LOWER(status) = 'complete'
ORDER BY num_of_item > 2
LIMIT 10;

--tugas 3
SELECT order_id, status, created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status = 'Complete'
AND created_at between '2025-01-01' and '2025-12-31'
LIMIT 10;

SELECT status FROM `bigquery-public-data.thelook_ecommerce.orders`