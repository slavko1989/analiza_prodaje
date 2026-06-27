SELECT 
    strftime('%Y', date) AS godina,
    strftime('%m', date) AS mesec,
    SUM(revenue) AS prihod
FROM sales
GROUP BY godina, mesec
ORDER BY godina, mesec;



CREATE VIEW dim_salespeople AS
SELECT 
    employees.employee_id,
--     employees.name,
    teams.team_name,
    territories.name AS city,
    territories.region
FROM employees
INNER JOIN teams 
    ON employees.team_id = teams.team_id
INNER JOIN territories 
    ON employees.territory_id = territories.territory_id;

CREATE VIEW fact_set AS
SELECT 
    sales.employee_id,
    sales.product_id,
    sales.customer_id,
    sales.date,
    sales.quantity,
    
    (sales.quantity * products.sale_price) AS revenue,
    (sales.quantity * products.sale_price) 
    - (sales.quantity * products.cost_price) AS profit
FROM sales
INNER JOIN products 
    ON sales.product_id = products.product_id;
	
	CREATE VIEW dim_products AS
SELECT 
    product_id,
    product_name,
    category,
    sale_price,
    cost_price
FROM products;

SELECT 
    employees.name AS employee_name,
    SUM(
        (sales.quantity * products.sale_price) 
        - (sales.quantity * products.cost_price)
    ) AS total_profit
FROM sales
INNER JOIN products 
    ON sales.product_id = products.product_id
INNER JOIN employees 
    ON sales.employee_id = employees.employee_id
GROUP BY employees.name
ORDER BY total_profit DESC;

SELECT 
    products.product_name,
    SUM(sales.quantity) AS total_quantity,
    SUM(sales.quantity * products.sale_price) AS revenue,
    SUM(
        (sales.quantity * products.sale_price) 
        - (sales.quantity * products.cost_price)
    ) AS profit
FROM sales
INNER JOIN products 
    ON sales.product_id = products.product_id
GROUP BY products.product_name
ORDER BY profit DESC;




