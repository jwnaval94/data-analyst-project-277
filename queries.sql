-- Cuenta el numero total de clientes registrados en la tabla costumers
select 
COUNT (*) as customers_count
from customers;
--Reporte 1: los 10 vendedores con más ingresos
-- Calcula el ingreso total y el número de operaciones por vendedor.
-- Ordena los resultados de mayor a menor ingreso total
-- y muestra únicamente los diez vendedores con mayor facturación.
select 
CONCAT (employees.first_name,' ',last_name) as seller,
count (sales.sales_id) as operations,
SUM(sales.quantity * products.price) as income
from employees
Inner join sales on employees.employee_id=sales.sales_person_id 
inner join products on sales.product_id=products.product_id 
group by employees.employee_id,CONCAT (employees.first_name,' ',last_name)
order by income desc
limit 10;
--Reporte 2: vendedores con ingresos por debajo del promedio
-- Identifica los vendedores cuyo ingreso promedio por venta
-- es inferior al promedio general de todas las ventas.
-- Ordena los resultados de menor a mayor ingreso promedio.
select 
CONCAT (employees.first_name,' ',last_name) as seller,
AVG(sales.quantity * products.price) as average_income
From employees
Inner join sales on employees.employee_id=sales.sales_person_id 
inner join products on sales.product_id=products.product_id 
group by employees.employee_id,CONCAT (employees.first_name,' ',last_name)
having AVG(sales.quantity * products.price)<(select AVG(sales.quantity * products.price)
from sales inner join products on sales.product_id=products.product_id)
order by average_income asc;
--Reporte 3: ingresos por día de la semana
--- Calcula el ingreso total por vendedor y día de la semana.
-- Presenta los días en inglés, en minúsculas y sin espacios sobrantes.
-- Redondea los ingresos hacia abajo y ordena los resultados
-- de lunes a domingo y alfabéticamente por vendedor.
select 
CONCAT (employees.first_name,' ',last_name) as seller,
LOWER(TRIM(TO_CHAR(sales.sale_date,'DAY'))) as day_of_week,
FLOOR(SUM(sales.quantity * products.price)) as income
From employees
Inner join sales on employees.employee_id=sales.sales_person_id 
inner join products on sales.product_id=products.product_id
group by employees.employee_id,CONCAT (employees.first_name,' ',last_name),
day_of_week,EXTRACT(ISODOW from sales.sale_date)
order by EXTRACT(ISODOW from sales.sale_date) asc, seller asc;










