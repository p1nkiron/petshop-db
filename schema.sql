drop table if exists order_items CASCADE;
drop table if exists supply_items CASCADE;
drop table if exists orders CASCADE;
drop table if exists supplies CASCADE;
drop table if exists products CASCADE;
drop table if exists categories CASCADE;
drop table if exists customers CASCADE;
drop table if exists employees CASCADE;
drop table if exists suppliers CASCADE;

create table categories (
    category_id serial primary key,
    name varchar(100) not null unique
);

create table products (
    product_id serial primary key,
    name varchar(200) not null,
    category_id int not null references categories(category_id),
    price numeric(10,2) not null check(price >= 0),
    unit varchar(20) not null default 'шт'
);

create table customers (
    customer_id serial primary key,
    full_name varchar(150) not null,
    phone varchar(20),
    email varchar(100)
);

create table employees (
    employee_id serial primary key,
    full_name varchar(150) not null,
    position varchar(100) not null,
    phone varchar(20)
);

create table suppliers (
    supplier_id serial primary key,
    name varchar(150) not null,
    phone varchar(20),
    email varchar(100)
);

create table orders (
    order_id serial primary key,
    order_date date not null default current_date,
    customer_id int not null references customers(customer_id),
    employee_id int not null references employees(employee_id),
    status varchar(50) not null default 'Оформлен'
);

create table order_items (
    order_id int not null references orders(order_id) on delete CASCADE,
    product_id int not null references products(product_id),
    quantity int not null check (quantity > 0),
    price_at_order numeric(10,2) not null check (price_at_order >= 0),
    primary key (order_id, product_id)
);

create table supplies (
    supply_id serial primary key,
    supply_date date not null default current_date,
    supplier_id int not null references suppliers(supplier_id)
);

create table supply_items (
    supply_id int not null references supplies(supply_id) on delete CASCADE,
    product_id int not null references products(product_id),
    quantity int not null check (quantity>0),
    purchase_price numeric(10,2) not null check (purchase_price >= 0),
    primary key (supply_id, product_id)
);
