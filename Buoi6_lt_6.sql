CREATE DATABASE Buoi6_lt_6;

CREATE SCHEMA session6;

SET search_path TO session6;

CREATE TABLE orders
(
    id           SERIAL PRIMARY KEY,
    customer_id  INT,
    order_date   DATE,
    total_amount NUMERIC(10, 2)
);

INSERT INTO orders (customer_id, order_date, total_amount)
VALUES (1, '2022-01-15', 5000000),
       (2, '2022-03-20', 7000000),
       (3, '2022-08-10', 8000000),
       (4, '2023-02-05', 12000000),
       (5, '2023-05-12', 15000000),
       (6, '2023-11-25', 18000000),
       (7, '2023-12-15', 10000000),
       (8, '2024-01-18', 9000000),
       (9, '2024-06-30', 11000000),
       (10, '2024-10-20', 13000000);

-- 1.Hiển thị tổng doanh thu, số đơn hàng, giá trị trung bình mỗi đơn (dùng SUM, COUNT, AVG) - Đặt bí danh cột lần lượt là total_revenue, total_orders, average_order_value
SELECT sum(o.total_amount) as total_revenue,
       count(o.id)         as total_orders,
       avg(total_amount)   as average_order_value
FROM orders o;
-- 2.Nhóm dữ liệu theo năm đặt hàng, hiển thị doanh thu từng năm (GROUP BY EXTRACT(YEAR FROM order_date))
SELECT EXTRACT(YEAR FROM order_date),
       SUM(o.total_amount)
FROM orders o
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY EXTRACT(YEAR FROM order_date);
-- 3.Chỉ hiển thị các năm có doanh thu trên 50 triệu (HAVING)
SELECT EXTRACT(YEAR FROM order_date),
       SUM(o.total_amount)
FROM orders o
GROUP BY EXTRACT(YEAR FROM order_date)
HAVING SUM(o.total_amount) > 50000000
ORDER BY EXTRACT(YEAR FROM order_date)
;
-- 4.Hiển thị 5 đơn hàng có giá trị cao nhất (dùng ORDER BY + LIMIT)
SELECT
    id,
    customer_id,
    order_date,
    total_amount
FROM orders
ORDER BY total_amount DESC
LIMIT 5;