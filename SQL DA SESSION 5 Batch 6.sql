SELECT ord.order_id,
       ord.status,
       usr.first_name,
       usr.last_name,
       prod.name,
       prod.category
FROM `bigquery-public-data.thelook_ecommerce.orders` AS ord
INNER JOIN `bigquery-public-data.thelook_ecommerce.users` AS usr
ON ord.user_id = usr.id
INNER JOIN `bigquery-public-data.thelook_ecommerce.order_items` AS oit
ON ord.order_id = oit.order_id
INNER JOIN `bigquery-public-data.thelook_ecommerce.products` prod
ON oit.product_id = prod.id;