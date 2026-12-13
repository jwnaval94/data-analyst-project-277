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
TRUNC (SUM(sales.quantity * products.price)) as income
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
TRUNC (AVG(sales.quantity * products.price)) as average_income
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
--Envio 7 Reporte 1: clientes por grupo de edad
-- Clasificamos los clientes por edad utilizando CASE WHEN.
-- Contamos los clientes de cada categoría utilizando COUNT.
-- Agrupamos los resultados con GROUP BY.
-- Ordenamos las categorías de edad con ORDER BY.
select
case when age < 26 then '16-25'
when age <=40 then '26-40'
else '40+'
end as age_category,
count (*)as age_count
from customers 
group by age_category
order by age_category;
--Envio 7 Reporte 2: clientes e ingresos por mes
-- Convertimos la fecha de venta al formato año-mes.
-- Contamos los clientes únicos con COUNT y DISTINCT.
-- Calculamos los ingresos multiplicando cantidad por precio.
-- Redondeamos los ingresos hacia abajo con FLOOR.
-- Agrupamos y ordenamos los resultados por mes.
SELECT
TO_CHAR(sales.sale_date, 'YYYY-MM') AS selling_month,
COUNT(DISTINCT sales.customer_id) AS total_customers,
FLOOR(SUM(sales.quantity * products.price)) AS income
FROM sales
INNER JOIN products
ON sales.product_id = products.product_id
GROUP BY selling_month
ORDER BY selling_month ASC;
-- Envío 7 - Reporte 3: Primera compra promocional
-- Identificamos la primera compra de cada cliente con ROW_NUMBER.
-- Relacionamos las tablas de clientes, ventas, productos y empleados.
-- Seleccionamos los clientes cuya primera compra tuvo precio cero.
-- Mostramos el nombre del cliente, la fecha y el vendedor.
-- Ordenamos los resultados por customer_id.
WITH first_purchase AS (
SELECT
sales.*,ROW_NUMBER() OVER (
PARTITION BY customer_id
ORDER BY sale_date ASC) AS purchase_number
FROM sales)
SELECT
CONCAT(customers.first_name, ' ', customers.last_name) AS customer,
first_purchase.sale_date AS sale_date,
CONCAT(employees.first_name, ' ', employees.last_name) AS seller
FROM first_purchase
INNER JOIN customers
ON first_purchase.customer_id = customers.customer_id
INNER JOIN products
ON first_purchase.product_id = products.product_id
INNER JOIN employees
ON first_purchase.sales_person_id = employees.employee_id
WHERE first_purchase.purchase_number = 1
AND products.price = 0
ORDER BY customers.customer_id ASC;









