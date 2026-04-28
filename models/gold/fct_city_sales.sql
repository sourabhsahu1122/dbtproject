SELECT 
order_date,
city,
COUNT(*) AS total_orders,
SUM(order_amount) AS total_sales
FROM {{ ref('stg_orders') }}
where payment_status = 'Paid'
GROUP BY order_date, city