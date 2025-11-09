CREATE TABLE Orders (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount NUMERIC(10,2)
);
INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-15', 1500000),
(2, '2024-01-20', 2300000),
(1, '2024-02-10', 4500000),
(3, '2024-02-15', 3200000),
(2, '2024-03-05', 6800000),
(4, '2024-03-20', 1200000),
(1, '2024-04-10', 5500000),
(3, '2024-04-25', 7200000),
(5, '2024-05-12', 3900000),
(2, '2024-05-28', 8500000),
(4, '2024-06-15', 2100000),
(1, '2024-06-30', 4800000);
--1.Hiển thị tổng doanh thu, số đơn hàng, giá trị trung bình mỗi đơn (dùng SUM, COUNT, AVG) - Đặt bí danh cột lần lượt là total_revenue, total_orders, average_order_value
Select sum(total_amount) as total_revenue,
count(customer_id) as total_orders,
avg(total_amount) as average_order_value
from Orders;
--2.Nhóm dữ liệu theo năm đặt hàng, hiển thị doanh thu từng năm (GROUP BY EXTRACT(YEAR FROM order_date))
Select extract (year from order_date) as year,
sum(total_amount) as total_revenue
from Orders
group by extract(year from order_date);
--3.Chỉ hiển thị các năm có doanh thu trên 50 triệu (HAVING)
Select extract (year from order_date) as year,
sum(total_amount) as total_revenue
from Orders
group by extract(year from order_date)
having sum(total_amount) > 50000000
--4.Hiển thị 5 đơn hàng có giá trị cao nhất (dùng ORDER BY + LIMIT)
Select customer_id, order_date, total_amount 
from Orders
order by total_amount DESC
Limit 5;