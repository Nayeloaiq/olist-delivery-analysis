USE olist_portfolio;

WITH delivery_check AS (
    SELECT
        CASE
            WHEN order_delivered_customer_date >= order_purchase_timestamp
             AND order_estimated_delivery_date >= order_purchase_timestamp
            THEN DATEDIFF(
                order_delivered_customer_date,
                order_estimated_delivery_date
            )
        END AS 延迟天数
    FROM orders
    WHERE order_status = 'delivered'
      AND order_purchase_timestamp >= '2017-01-01'
      AND order_purchase_timestamp < '2018-08-01'
)

SELECT
    COUNT(*) AS 已送达订单数,
    COUNT(延迟天数) AS 有效日期订单数,
    SUM(延迟天数 < 0) AS 提前送达订单数,
    SUM(延迟天数 = 0) AS 预计当天送达订单数,
    SUM(延迟天数 > 0) AS 延迟订单数,
    ROUND(
        SUM(延迟天数 > 0) / NULLIF(COUNT(延迟天数), 0) * 100,
        2
    ) AS 延迟配送率百分数
FROM delivery_check;
