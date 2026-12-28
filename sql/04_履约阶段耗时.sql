-- 三个阶段的有效样本数和平均天数
USE olist_portfolio;

WITH durations AS (
    SELECT
        CASE
            WHEN order_delivered_customer_date >= order_purchase_timestamp
            THEN TIMESTAMPDIFF(
                SECOND,
                order_purchase_timestamp,
                order_delivered_customer_date
            ) / 86400.0
        END AS 总配送天数,
        -- 先计算秒数，再折算为天数。
        CASE
            WHEN order_approved_at >= order_purchase_timestamp
             AND order_delivered_carrier_date >= order_approved_at
            THEN TIMESTAMPDIFF(
                SECOND,
                order_approved_at,
                order_delivered_carrier_date
            ) / 86400.0
        END AS 交运前天数,

        CASE
            WHEN order_delivered_carrier_date >= order_purchase_timestamp
             AND order_delivered_customer_date >= order_delivered_carrier_date
            THEN TIMESTAMPDIFF(
                SECOND,
                order_delivered_carrier_date,
                order_delivered_customer_date
            ) / 86400.0
        END AS 运输阶段天数

    FROM orders
    WHERE order_status = 'delivered'
      AND order_purchase_timestamp >= '2017-01-01'
      AND order_purchase_timestamp < '2018-08-01'
)

SELECT
    COUNT(总配送天数) AS 总配送有效订单数,
    ROUND(AVG(总配送天数), 2) AS 平均总配送天数,
    COUNT(交运前天数) AS 交运前有效订单数,
    ROUND(AVG(交运前天数), 2) AS 平均交运前天数,
    COUNT(运输阶段天数) AS 运输阶段有效订单数,
    ROUND(AVG(运输阶段天数), 2) AS 平均运输阶段天数
FROM durations;
