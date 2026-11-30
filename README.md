# Учёт продаж в зоомагазине

Лабораторная работа по проектированию реляционной базы данных в рамках дисциплины **«Базы данных и СУБД»**.

Проект посвящён разработке базы данных для учёта продаж товаров в зоомагазине и последующего анализа продаж с помощью SQL-запросов.

---

## Что это и зачем

Спроектирована и нормализована до **третьей нормальной формы (3НФ)** реляционная база данных для учёта продаж в зоомагазине.

**Цель проекта** - разработать структуру базы данных, которая обеспечивает целостность и непротиворечивость информации, минимизирует избыточность данных и позволяет выполнять аналитические запросы.

**Результат работы:**
- документ с описанием проектирования и нормализации базы данных (`docs/Проектирование БД.xlsx`);
- SQL-скрипты для создания структуры БД и заполнения её тестовыми данными (`sql/schema.sql`, `sql/data.sql`);
- набор аналитических SQL-запросов (`sql/queries.sql`).


---

## Структура проекта

``` text
petshop-db/
│
├── .gitignore
├── README.md
│
├── docs/
│   └── Проектирование БД.xlsx
│
├── images/
│   ├── img_1.png
│   ├── img_2.png
│   ├── img_3.png
│   ├── img_4.png
│   ├── img_5.png
│   └── img_6.png
│
└── sql/
    ├── schema.sql
    ├── data.sql
    └── queries.sql
```

---
## Как запустить проект

Для работы потребуется установленный PostgreSQL (проект проверен на версии 18.6) и доступ к командной строке `psql`.

Клонируй репозиторий:

``` bash
git clone https://github.com/p1nkiron/petshop-db.git
cd petshop-db
```

Создай базу данных и выполни SQL-скрипты в следующем порядке.

В PowerShell можно выполнить всё одной строкой:

``` powershell
psql -U postgres -d postgres -c "CREATE DATABASE petshop_db;" ; psql -U postgres -d petshop_db -f sql/schema.sql -f sql/data.sql -f sql/queries.sql
```

Команда последовательно:

1.  Создаёт базу данных `petshop_db`.
2.  Создаёт таблицы и связи между ними.
3.  Загружает тестовые данные.
4.  Выполняет аналитические SQL-запросы из файла `queries.sql`.

После выполнения скриптов база данных готова к работе.

---

## Аналитический результат

Нормализованная структура БД позволяет легко получать ключевые бизнес-метрики без дублирования данных и аномалий. Ниже - шесть типовых аналитических запросов, покрывающих основные сценарии анализа зоомагазина: от списка заказов до анализа активности сотрудников.


### 1. Все заказы с информацией о покупателе и сотруднике

```sql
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
```
Пример вывода:
![ex1](images/img_1.png)

### 2. Детализация заказа
```sql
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
```
Пример вывода:
![ex2](images/img_2.png)

### 3. Общая сумма каждого заказа
```sql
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
```
Пример вывода:
![ex3](images/img_3.png)

### 4. Поставки с информацией о поставщике
```sql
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
```
Пример вывода:
![ex4](images/img_4.png)

### 5. Товары по категориям
```sql
select 
    c.name as category,
    p.name as product,
    p.price,
    p.unit
from products p
join categories c on p.category_id = c.category_id
order by c.name, p.name;
```
Пример вывода:
![ex5](images/img_5.png)

### 6. Количество заказов по сотрудникам
```sql
select 
    e.full_name,
    e.position,
    count(o.order_id) as orders_count
from employees e
left join orders o on e.employee_id = o.employee_id
group by e.employee_id, e.full_name, e.position
order by orders_count DESC;
```
Пример вывода:
![ex6](images/img_6.png)
