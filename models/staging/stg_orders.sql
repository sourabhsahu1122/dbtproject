SELECT
  order_id,
  order_date,
  customer_id,
  INITCAP(customer_name) AS customer_name,
  UPPER(city) AS city,
  country,
  product_category,
  product_name,
  quantity,
  unit_price,
  order_amount,
  order_amount * 0.1 AS discount_amount,
  payment_status
FROM {{ source('raw', 'RAW_ORDERS') }}