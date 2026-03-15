create schema sales;
create table sales.customers (
	customer_id serial primary key,
	first_name varchar(50) not null,
	last_name varchar(50) not null,
	email text not null unique,
	phone int
);
create table sales.products (
	product_id serial primary key,
	product_name varchar(100) not null,
	price numeric(10,2) not null,
	stock_quantity int not null
);
create table sales.orders (
	order_id serial primary key,
	customer_id int not null references sales.customers(customer_id),
	order_date date not null
);
create table sales.orderitems (
	order_item serial primary key,
	order_id int not null references sales.orders(order_id),
	product_id int not null references sales.products(product_id),
	quantity int not null check(quantity >= 1)
);
