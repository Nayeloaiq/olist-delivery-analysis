# 准备 Olist 数据

来源为 Olist 在 Kaggle 发布的 [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)。使用数据时请遵守原页面的许可条件并保留来源说明。仓库不分发原始 CSV。

下载并解压后，将下列七份 UTF-8 文件直接放在本说明所在的 `data/` 目录中，保留原文件名和表头。无需地理坐标表及商家表。Notebook 从 CSV 读取数据，不需要数据库账号。

| 原始文件 | MySQL 表名 | 行数 | 一行代表 |
|---|---|---:|---|
| olist_orders_dataset.csv | orders | 99,441 | 一笔订单及其履约时间 |
| olist_order_items_dataset.csv | order_items | 112,650 | 订单中的一件商品 |
| olist_order_payments_dataset.csv | order_payments | 103,886 | 一条支付记录 |
| olist_order_reviews_dataset.csv | order_reviews | 99,224 | 一条评价记录 |
| olist_customers_dataset.csv | customers | 99,441 | 一条订单关联的客户记录 |
| olist_products_dataset.csv | products | 32,951 | 一个商品编号 |
| product_category_name_translation.csv | category_translation | 71 | 一项品类名称翻译 |

## 关联与核对

- 订单、明细、支付、评价通过 `order_id` 关联。同一订单可以有多件商品、多笔支付和多条评价，直接连接会重复计算金额。
- 客户州通过 `customer_id` 关联。商品信息通过 `product_id` 关联，品类翻译键为 `product_category_name`。本次分析以客户州为主，商品与翻译表用于数据质量检查。
- 日期字段保留完整时间戳。交运前耗时从支付确认到交运，运输耗时从交运到实际送达，总配送耗时从购买到实际送达。

## 单独运行 MySQL 查询

在 MySQL 8.4 的 `olist_portfolio` 库中，五份查询只涉及前三张表。已有数据时先核对行数，无需重复导入。新环境可用 Workbench 导入向导按上表命名，导入后再运行 [SQL 文件](../sql/)。

将 ID 保留为字符串，金额使用两位小数的 DECIMAL，日期时间使用 DATETIME，空时间导入为 NULL。原始 CSV 文件名无需修改。单独运行 MySQL 查询不影响 Notebook 的 SQLite 月度复核。

返回[项目首页](../README.md)。
