-- 按订单分别汇总商品与支付，再关联。此处检查全部状态中按编号排序的前 20 单。
USE olist_portfolio;

WITH item_summary AS (
    SELECT
        order_id,
        COUNT(*) AS item_count,
        SUM(price) AS item_amount,
        SUM(freight_value) AS freight_amount
    FROM order_items
    GROUP BY order_id
),
payment_summary AS (
    SELECT
        order_id,
        COUNT(*) AS payment_count,
        SUM(payment_value) AS paid_amount
    FROM order_payments
    GROUP BY order_id
)
SELECT
    o.order_id,
    o.order_status,
    i.item_count AS 商品件数,
    i.item_amount AS 商品金额,
    i.freight_amount AS 运费,
    p.payment_count AS 支付记录数,
    p.paid_amount AS 支付总额,
    ROUND(i.item_amount + i.freight_amount - p.paid_amount, 2) AS 金额差额
FROM orders AS o
LEFT JOIN item_summary AS i ON o.order_id = i.order_id
LEFT JOIN payment_summary AS p ON o.order_id = p.order_id
ORDER BY order_id
LIMIT 20;
