-- ФИО: Ильина Ксения
-- Группа: ИНБО-21-23
-- Файл: check.sql


-- 1. Проверка количества строк во всех таблицах

SELECT 'customers' AS table_name, count(*) FROM olist.customers
UNION ALL SELECT 'orders', count(*) FROM olist.orders
UNION ALL SELECT 'order_items', count(*) FROM olist.order_items
UNION ALL SELECT 'order_payments', count(*) FROM olist.order_payments
UNION ALL SELECT 'order_reviews', count(*) FROM olist.order_reviews
UNION ALL SELECT 'products', count(*) FROM olist.products
UNION ALL SELECT 'sellers', count(*) FROM olist.sellers
UNION ALL SELECT 'geolocation', count(*) FROM olist.geolocation
UNION ALL SELECT 'product_category_name_translation', count(*) FROM olist.product_category_name_translation;


-- 2. Проверка на наличие NULL в ключевых полях (должно быть 0)

SELECT 'NULL customer_id in orders' AS check_name, count(*) AS null_count FROM olist.orders WHERE customer_id IS NULL
UNION ALL SELECT 'NULL order_id in order_items', count(*) FROM olist.order_items WHERE order_id IS NULL
UNION ALL SELECT 'NULL product_id in order_items', count(*) FROM olist.order_items WHERE product_id IS NULL
UNION ALL SELECT 'NULL seller_id in order_items', count(*) FROM olist.order_items WHERE seller_id IS NULL
UNION ALL SELECT 'NULL order_id in order_payments', count(*) FROM olist.order_payments WHERE order_id IS NULL
UNION ALL SELECT 'NULL order_id in order_reviews', count(*) FROM olist.order_reviews WHERE order_id IS NULL;



-- 3. Проверка на наличие «осиротевших» ссылок (должно быть 0)


-- 3.1. Заказы без клиентов
SELECT 'orphan_customers' AS check_name, count(*) 
FROM olist.orders o
LEFT JOIN olist.customers c ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 3.2. Позиции заказов без заказов
SELECT 'orphan_orders_in_items' AS check_name, count(*) 
FROM olist.order_items oi
LEFT JOIN olist.orders o ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

-- 3.3. Позиции заказов без товаров
SELECT 'orphan_products_in_items' AS check_name, count(*) 
FROM olist.order_items oi
LEFT JOIN olist.products p ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;

-- 3.4. Позиции заказов без продавцов
SELECT 'orphan_sellers_in_items' AS check_name, count(*) 
FROM olist.order_items oi
LEFT JOIN olist.sellers s ON oi.seller_id = s.seller_id
WHERE s.seller_id IS NULL;

-- 3.5. Платежи без заказов
SELECT 'orphan_orders_in_payments' AS check_name, count(*) 
FROM olist.order_payments op
LEFT JOIN olist.orders o ON op.order_id = o.order_id
WHERE o.order_id IS NULL;

-- 3.6. Отзывы без заказов
SELECT 'orphan_orders_in_reviews' AS check_name, count(*) 
FROM olist.order_reviews r
LEFT JOIN olist.orders o ON r.order_id = o.order_id
WHERE o.order_id IS NULL;