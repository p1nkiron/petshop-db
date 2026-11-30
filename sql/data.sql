insert into categories (category_id, name) values
    (1, 'Корма'),
    (2, 'Игрушки'),
    (3, 'Наполнители');

insert into products (product_id, name, category_id, price, unit) values
    (1, 'Сухой корм для кошек', 1, 1200.00, 'шт'),
    (2, 'Игрушка-мышка', 2, 250.00, 'шт'),
    (3, 'Наполнитель древесный', 3, 500.00, 'шт');

insert into customers (customer_id, full_name, phone, email) values
    (1, 'Иванова Анна Петровна', '+7-900-111-22-33', 'anna@gmail.com'),
    (2, 'Петров Илья Андреевич', '+7-900-222-33-44', 'ilya@gmail.com');

insert into employees (employee_id, full_name, position, phone) values
    (1, 'Сидорова Мария Олеговна', 'Продавец-консультант', '+7-900-555-66-77'),
    (2, 'Кузнецов Павел Сергеевич', 'Администратор', '+7-900-777-88-99');

insert into suppliers (supplier_id, name, phone, email) values
    (1, 'ООО «ЗооПоставка»', '+7-900-123-45-67', 'zoo@gmail.com'),
    (2, 'ООО «Мир животных»', '+7-900-444-55-66', 'mir@gmail.com');

insert into orders (order_id, order_date, customer_id, employee_id, status) values
    (1001, '2026-10-20', 1, 1, 'Оформлен'),
    (1002, '2026-10-21', 2, 2, 'Выполнен');

insert into order_items (order_id, product_id, quantity, price_at_order) values
    (1001, 1, 2, 1200.00),
    (1001, 2, 1, 250.00),
    (1002, 1, 1, 1150.00),
    (1002, 3, 2, 500.00);

insert into supplies (supply_id, supply_date, supplier_id) values
    (501, '2026-10-15', 1),
    (502, '2026-10-19', 2);

insert into supply_items (supply_id, product_id, quantity, purchase_price) values
    (501, 1, 50, 800.00),
    (501, 2, 30, 150.00),
    (502, 3, 40, 300.00);

select setval('categories_category_id_seq', (select max(category_id) from categories));
select setval('products_product_id_seq', (select max(product_id) from products));
select setval('customers_customer_id_seq', (select max(customer_id) from customers));
select setval('employees_employee_id_seq', (select max(employee_id) from employees));
select setval('suppliers_supplier_id_seq', (select max(supplier_id) from suppliers));
select setval('orders_order_id_seq', (select max(order_id) from orders));
select setval('supplies_supply_id_seq', (select max(supply_id) from supplies));

SELECT * FROM categories;
SELECT * FROM products;
SELECT * FROM orders;