create database session07_bai02;
use session07_bai02;

create table products(
	id int,
    name varchar(50),
    price decimal(10.2)
);

create table order_items(
	order_id int,
    product_id int ,
    quantity int
);

insert into products
values (1,'binh',200000),
(2,'hoang',300000),
(3,'kien',340000);

insert into order_items
values (101,1,7),
(102,2,5),
(103,3,3);

select * from products;
select * from order_items;
-- bài 2
SELECT *
FROM products
WHERE id IN (
    SELECT product_id
    FROM order_items
);
