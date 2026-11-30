--Все заказы с информацией о покупателе и сотруднике
select 
    o.order_id,
    o.order_date,
    o.status,
    c.full_name as customer,
    e.full_name as employee
from orders o
join customers c on o.customer_id = c.customer_id
join employees e on o.employee_id = e.employee_id
order by o.order_date;

--Детализация заказа
select 
    o.order_id,
    o.order_date,
    p.name as product,
    oi.quantity,
    oi.price_at_order,
    (oi.quantity * oi.price_at_order) as position_sum
from order_items oi
join orders o on oi.order_id = o.order_id
join products p on oi.product_id = p.product_id
order by o.order_id, p.name;

--Общая сумма каждого заказа
select 
    o.order_id,
    o.order_date,
    c.full_name as customer,
    sum(oi.quantity * oi.price_at_order) as total_sum
from orders o
join order_items oi on o.order_id = oi.order_id
join customers c on o.customer_id = c.customer_id
group by o.order_id, o.order_date, c.full_name
order by o.order_id;

--Поставки с информацией о поставщике
select 
    s.supply_id,
    s.supply_date,
    sup.name as supplier,
    p.name as product,
    si.quantity,
    si.purchase_price,
    (si.quantity * si.purchase_price) as supply_sum
from supply_items si
join supplies s on si.supply_id = s.supply_id
join suppliers sup on s.supplier_id = sup.supplier_id
join products p on si.product_id = p.product_id
order by s.supply_date;

--Товары по категориям
select 
    c.name as category,
    p.name as product,
    p.price,
    p.unit
from products p
join categories c on p.category_id = c.category_id
order by c.name, p.name;

--Количество заказов по сотрудникам
select 
    e.full_name,
    e.position,
    count(o.order_id) as orders_count
from employees e
left join orders o on e.employee_id = o.employee_id
group by e.employee_id, e.full_name, e.position
order by orders_count DESC;
