create database session07_bai01_03_04_05;
use session07_bai01_03_04_05;

create table customers(
	id int unique,
    name varchar(50),
    email varchar(50) not null unique
);
create table orders(
	id int unique,
    customer_id int ,
    order_date date,
    total_amount decimal(9,2)
);

insert into customers
values(1,'Bình','binh@gmail.com'),
(2,'long','long@gmail.com'),
(3,'tuan','tuan@gmail.com'),
(4,'manh','manh@gmail.com'),
(5,'hoang','hoang@gmail.com'),
(6,'dat','dat@gmail.com'),
(7,'kien','kien@gmail.com');

insert into orders
values(1,1,'2025-10-10',500000),
(2,2,'2025-10-10',500000),
(3,3,'2025-1-12',2500000),
(4,4,'2025-4-1',5500000),
(5,5,'2025-5-10',600000),
(6,6,'2025-7-3',870000),
(7,7,'2025-3-6',6600000);

select * from customers ;
select * from orders;
-- bai 01
SELECT *
FROM customers
WHERE id IN (
    SELECT customer_id
    FROM orders
);

-- bai03
SELECT *
FROM orders
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM orders
);

-- bài 04
SELECT
    name,
    (
        SELECT COUNT(*)
        FROM orders
        WHERE orders.customer_id = customers.id
    ) `Số lượng đơn hàng`
FROM customers;

-- bài 05
SELECT *
FROM customers
WHERE id = (
    SELECT customer_id
    FROM orders
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
    HAVING SUM(total_amount) = (
        SELECT MAX(tongtien)
        FROM (
            SELECT SUM(total_amount) AS tongtien
            FROM orders
            GROUP BY customer_id
        ) AS t
    )
);


