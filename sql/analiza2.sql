SELECT 
    employees.name AS employee_name,

    SUM(sales.quantity) AS total_quantity,

    SUM(sales.quantity * products.sale_price) AS total_revenue,

    SUM(
        (sales.quantity * products.sale_price)
        -
        (sales.quantity * products.cost_price)
    ) AS total_profit

FROM sales

INNER JOIN products 
    ON sales.product_id = products.product_id

INNER JOIN employees 
    ON sales.employee_id = employees.employee_id

GROUP BY employees.name;


select employees.name as employee_name,
products.product_name,products.category,
sales.quantity, sales.date
from sales
INNER JOIN products 
    ON sales.product_id = products.product_id
INNER JOIN employees 
    ON sales.employee_id = employees.employee_id;
	

select employees.name as employee_name, products.product_name,
(sales.quantity * products.sale_price) as revenue from sales
INNER JOIN products 
    ON sales.product_id = products.product_id
INNER JOIN employees 
    ON sales.employee_id = employees.employee_id
	order by revenue desc;

select employees.name as employee_name, products.product_name,
(products.sale_price - products.cost_price) * sales.quantity as profit from sales
INNER JOIN products 
    ON sales.product_id = products.product_id
INNER JOIN employees 
    ON sales.employee_id = employees.employee_id
order by profit desc;

select employees.name as employee_name,
sum(sales.quantity) as total_quantity,
sum(products.sale_price - products.cost_price) * sales.quantity as total_profit
from sales
INNER JOIN products 
    ON sales.product_id = products.product_id
INNER JOIN employees 
    ON sales.employee_id = employees.employee_id
group by employee_name
order by total_profit desc;	

select products.product_name,
sum(sales.quantity) as total_quantity
from sales
INNER JOIN products 
    ON sales.product_id = products.product_id
	group by products.product_name
	order by total_quantity desc;
	
select products.category,
sum(sales.quantity) as total_quantity,
sum(sales.quantity * products.sale_price) as total_revenue,
sum(products.sale_price - products.cost_price) * sales.quantity as total_profit
from sales
INNER JOIN products 
    ON sales.product_id = products.product_id
	group by products.category;

select
    sales.date,
    COUNT(*) AS total_sales
FROM sales
GROUP BY sales.date;

SELECT COUNT(*) AS total_sales
FROM sales;





	
	
	