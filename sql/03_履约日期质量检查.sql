USE olist_portfolio;

SELECT
    COUNT(*) AS 已送达订单数,
    SUM(order_approved_at IS NULL) AS 缺少支付确认时间,
    SUM(order_delivered_carrier_date IS NULL) AS 缺少交运时间,
    SUM(order_delivered_customer_date IS NULL) AS 缺少实际送达时间,
    SUM(order_estimated_delivery_date IS NULL) AS 缺少预计送达日期
FROM orders
WHERE order_status = 'delivered'
  AND order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp < '2018-08-01';

SELECT
    SUM(order_approved_at < order_purchase_timestamp)
        AS 支付确认早于购买,
    SUM(order_delivered_carrier_date < order_approved_at)
        AS 交运早于支付确认,
    SUM(order_delivered_customer_date < order_delivered_carrier_date)
        AS 送达早于交运,
    SUM(order_delivered_customer_date < order_purchase_timestamp)
        AS 送达早于购买,
    SUM(order_delivered_carrier_date < order_purchase_timestamp)
        AS 交运早于购买订单数
FROM orders
WHERE order_status = 'delivered'
  AND order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp < '2018-08-01';
