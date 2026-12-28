-- 按购买月份汇总最终已送达订单。商品成交额不含运费。
USE olist_portfolio;
DESC orders;

WITH order_summary AS (
    SELECT order_id, SUM(price) AS item_amount
    FROM order_items
    GROUP BY order_id
),
monthly_summary AS (
    SELECT
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
        COUNT(*) AS order_count,
        COUNT(i.order_id) AS orders_with_items,
        SUM(i.item_amount) AS item_amount,
        SUM(i.item_amount) / NULLIF(COUNT(i.order_id), 0) AS avg_item_amount
    FROM orders AS o
    LEFT JOIN order_summary AS i ON o.order_id = i.order_id
    WHERE o.order_status = 'delivered'
      AND o.order_purchase_timestamp >= '2017-01-01'
      AND o.order_purchase_timestamp < '2018-08-01'
    GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
),
monthly_comparison AS (
    SELECT
        *,
        LAG(item_amount) OVER (ORDER BY order_month) AS previous_month_amount
    FROM monthly_summary
)
SELECT
    order_month AS 月份,
    order_count AS 已送达订单数,
    order_count - orders_with_items AS 缺少商品明细订单数,
    ROUND(item_amount, 2) AS 商品成交额,
    ROUND(avg_item_amount, 2) AS 平均每单商品金额,
    ROUND(
        (item_amount - previous_month_amount) / NULLIF(previous_month_amount, 0) * 100,
        2
    ) AS 商品成交额环比百分数
FROM monthly_comparison
ORDER BY order_month;
