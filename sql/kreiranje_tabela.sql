CREATE TABLE territories (
    territory_id INTEGER PRIMARY KEY,
    name TEXT,
    region TEXT
);


CREATE TABLE teams (
    team_id INTEGER PRIMARY KEY,
    team_name TEXT,
    manager TEXT
);


CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    name TEXT,
    team_id INTEGER,
    territory_id INTEGER,
    FOREIGN KEY(team_id) REFERENCES teams(team_id),
    FOREIGN KEY(territory_id) REFERENCES territories(territory_id)
);


CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT,
    city TEXT,
    territory_id INTEGER,
    FOREIGN KEY(territory_id) REFERENCES territories(territory_id)
);


CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT,
    category TEXT,
    cost_price REAL,
    sale_price REAL
);


CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY,
    date TEXT,
    customer_id INTEGER,
    product_id INTEGER,
    employee_id INTEGER,
    quantity INTEGER,
    revenue REAL,

    FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY(product_id) REFERENCES products(product_id),
    FOREIGN KEY(employee_id) REFERENCES employees(employee_id)
);


CREATE TABLE expenses (
    expense_id INTEGER PRIMARY KEY,
    date TEXT,
    territory_id INTEGER,
    expense_type TEXT,
    amount REAL,

    FOREIGN KEY(territory_id) REFERENCES territories(territory_id)
);