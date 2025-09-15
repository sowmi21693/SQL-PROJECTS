create database inventory_management;
use inventory_management;
-- Categories
CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100)
	);

-- Suppliers
CREATE TABLE Suppliers (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(100),
    contact_name VARCHAR(100),
    contact_phone VARCHAR(20),
    email VARCHAR(100),
    address TEXT
);

-- Locations
CREATE TABLE Locations (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    location_name VARCHAR(100)
);

-- Products
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    description TEXT,
    category_id INT,
    supplier_id INT,
    unit_price DECIMAL(10,2),
    reorder_level INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id),
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
);

-- Inventory
CREATE TABLE Inventory (
    product_id INT,
    location_id INT,
    quantity INT,
    PRIMARY KEY (product_id, location_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (location_id) REFERENCES Locations(location_id)
);

-- Customers
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100),
    location VARCHAR(100)
);

-- Employees
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100),
    job_title VARCHAR(100),
    hire_date DATE
);

-- Orders
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    employee_id INT,
    order_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

-- OrderDetails
CREATE TABLE OrderDetails (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Transactions
CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    transaction_type ENUM('IN', 'OUT'),
    quantity INT,
    transaction_date DATE,
    location_id INT,
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (location_id) REFERENCES Locations(location_id)
);


INSERT INTO Categories (category_name) VALUES 
('Electronics'),
('washing machine'),
('heater'),
('Fan'),
('Ac'),
('Geoceries');

INSERT INTO Suppliers (supplier_name, contact_name, contact_phone, email, address) VALUES
('Tech Solutions Inc', 'Alice Johnson', '555-1234', 'alice@techsol.com', '123 Tech Park'),
('Office Depot', 'Bob Williams', '555-5678', 'bob@officedepot.com', '456 Office Street'),
('Global Gadgets', 'Charlie Brown', '555-9012', 'charlie@globalgadgets.com', '789 Gadget Road');

INSERT INTO Locations (location_name) VALUES
('Main Warehouse'), ('Store Front');


INSERT INTO Products (product_name, description, category_id, supplier_id, unit_price, reorder_level) VALUES
('LED TV', '42 inch Smart LED', 1, 1, 25000.00, 5),
('Dining Table', 'Wooden 6 seater', 2, 2, 15000.00, 2),
('Rice Bag', '25kg bag', 3, 1, 1200.00, 10);


INSERT INTO Customers (customer_name, phone, email, location) VALUES
('Ravi Kumar', '9000000001', 'rajesh@gmail.com', 'Chennai'),
('Anita Roy', '9000000002', 'anitha@gmail.com', 'Bangalore'),
('sowmiya', '9000000003', 'sowmiya@gmail.com', 'Madhurai'),
('madhumitha', '9568974231', 'madhumitha@gmail.com', 'Delhi');


INSERT INTO Employees (employee_name, job_title, hire_date) VALUES
('Alice Brown', 'Sales Manager', '2023-06-15'),
('Bob Smith', 'Inventory Specialist', '2022-11-01'),
('Charlie Davis', 'Procurement Officer', '2024-02-10'),
('joe', 'sales Executives', '2023-08-18');


INSERT INTO Orders (customer_id, employee_id, order_date, status) VALUES
(1, 2, '2024-08-15', 'Pending'),
(2, 1, '2024-08-16', 'Completed'),
(3, 3, '2024-08-17', 'Shipped'),
(1, 1, '2025-07-01', 'Completed'),
(2, 2, '2025-07-02', 'Pending');


INSERT INTO OrderDetails (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 2, 25000.00),
(1, 3, 1, 1200.00),
(2, 2, 1, 15000.00),
(1, 1, 1, 25000.00),
(1, 3, 2, 1200.00),
(2, 2, 1, 15000.00);


INSERT INTO Inventory (product_id, location_id, quantity) VALUES
(1, 3, 4), (1, 2, 3),
(2, 4, 1), (2, 2, 0),
(3, 1, 8), (3, 2, 5);


INSERT INTO Transactions (product_id, transaction_type, quantity, transaction_date, location_id) VALUES
(1, 'IN', 10, '2025-06-15', 1),
(1, 'OUT', 3, '2025-07-01', 2),
(3, 'OUT', 2, '2025-07-01', 1),
(1, 'IN', 10, '2025-08-24', 1),
(2, 'OUT', 3, '2025-08-24', 2),
(3, 'IN', 15, '2025-08-24', 1);


SELECT p.product_id, p.product_name, i.quantity
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
WHERE i.quantity < 10;

SELECT supplier_name, contact_name, contact_phone, email, address
FROM Suppliers;

SELECT order_id, customer_id, employee_id, order_date, status
FROM Orders
WHERE order_date >= CURDATE() - INTERVAL 30 DAY;


SELECT p.product_id, p.product_name, SUM(i.quantity) AS total_quantity, p.reorder_level
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
GROUP BY p.product_id, p.product_name, p.reorder_level
HAVING total_quantity < p.reorder_level;

SELECT employee_name, job_title
FROM Employees;

SELECT product_name, description
FROM Products
WHERE category_id = 1;

SELECT c.customer_name, SUM(od.quantity * od.unit_price) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN OrderDetails od ON o.order_id = od.order_id
GROUP BY c.customer_name
HAVING total_spent > 500;

SELECT location_id, location_name
FROM Locations;

SELECT p.product_id, p.product_name
FROM Products p
LEFT JOIN OrderDetails od ON p.product_id = od.product_id
WHERE od.product_id IS NULL;

SELECT transaction_id, product_id, transaction_type, quantity, transaction_date, location_id
FROM Transactions
WHERE transaction_type = 'IN';


SELECT product_name, unit_price
FROM Products
ORDER BY unit_price DESC;

SELECT order_id, customer_id, order_date, status
FROM Orders
ORDER BY order_date DESC;


SELECT customer_name, phone, email, location
FROM Customers
WHERE location = 'Chennai';

SELECT employee_name, job_title, hire_date
FROM Employees
ORDER BY hire_date ASC;


SELECT product_name, unit_price
FROM Products
WHERE category_id = 1
  AND unit_price BETWEEN 10000 AND 30000;

SELECT p.product_name, i.location_id, i.quantity
FROM Inventory i
JOIN Products p ON i.product_id = p.product_id
ORDER BY i.quantity ASC;


SELECT transaction_id, product_id, transaction_type, quantity, transaction_date
FROM Transactions
WHERE transaction_date BETWEEN '2025-07-01' AND '2025-08-24';


SELECT supplier_name, contact_name, email
FROM Suppliers
ORDER BY supplier_name ASC;


SELECT order_id, customer_id, order_date, status
FROM Orders
WHERE status = 'Completed';


SELECT product_id, product_name
FROM Products
WHERE product_name LIKE '%Bag%';




SELECT p.product_name, SUM(i.quantity) AS total_quantity
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
GROUP BY p.product_name;


SELECT o.order_id, c.customer_name, o.order_date, o.status
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id;


SELECT p.product_name, s.supplier_name, s.contact_phone, s.email
FROM Products p
JOIN Suppliers s ON p.supplier_id = s.supplier_id;

SELECT o.order_id, e.employee_name, e.job_title, o.order_date
FROM Orders o
JOIN Employees e ON o.employee_id = e.employee_id;


SELECT od.order_id, p.product_name, od.quantity, od.unit_price
FROM OrderDetails od
JOIN Products p ON od.product_id = p.product_id
WHERE od.order_id = 1;


SELECT t.transaction_id, p.product_name, t.transaction_type, t.quantity, t.transaction_date
FROM Transactions t
JOIN Products p ON t.product_id = p.product_id;


SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM Categories c
LEFT JOIN Products p ON c.category_id = p.category_id
GROUP BY c.category_name;


SELECT s.supplier_name, p.product_name
FROM Suppliers s
LEFT JOIN Products p ON s.supplier_id = p.supplier_id
ORDER BY s.supplier_name;

SELECT c.customer_name, o.order_id, o.order_date, o.status
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
ORDER BY c.customer_name, o.order_date;


SELECT p.product_name, s.supplier_name, s.contact_phone, s.email, SUM(i.quantity) AS total_quantity
FROM Products p
JOIN Suppliers s ON p.supplier_id = s.supplier_id
JOIN Inventory i ON p.product_id = i.product_id
GROUP BY p.product_name, s.supplier_name, s.contact_phone, s.email
HAVING total_quantity = 0;




--- Aggregation

SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM Categories c
LEFT JOIN Products p ON c.category_id = p.category_id
GROUP BY c.category_name;


SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month, 
       SUM(od.quantity * od.unit_price) AS total_sales
FROM Orders o
JOIN OrderDetails od ON o.order_id = od.order_id
WHERE o.status IN ('Completed', 'Shipped')
GROUP BY month
ORDER BY month;



SELECT AVG(order_total) AS avg_order_value
FROM (
    SELECT o.order_id, SUM(od.quantity * od.unit_price) AS order_total
    FROM Orders o
    JOIN OrderDetails od ON o.order_id = od.order_id
    GROUP BY o.order_id
) AS sub;



SELECT SUM(i.quantity * p.unit_price) AS total_inventory_value
FROM Inventory i
JOIN Products p ON i.product_id = p.product_id;


SELECT c.customer_name, COUNT(o.order_id) AS total_orders
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name;


SELECT p.product_name, SUM(od.quantity) AS total_quantity_ordered
FROM OrderDetails od
JOIN Products p ON od.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity_ordered DESC;



SELECT s.supplier_name, SUM(od.quantity * od.unit_price) AS total_purchases
FROM Suppliers s
JOIN Products p ON s.supplier_id = p.supplier_id
JOIN OrderDetails od ON p.product_id = od.product_id
GROUP BY s.supplier_name;



SELECT e.employee_name, SUM(od.quantity * od.unit_price) AS total_sales
FROM Employees e
JOIN Orders o ON e.employee_id = o.employee_id
JOIN OrderDetails od ON o.order_id = od.order_id
WHERE o.status IN ('Completed', 'Shipped')
GROUP BY e.employee_name;



SELECT ROUND(SUM(od.quantity * od.unit_price) / COUNT(DISTINCT o.order_date), 2) AS daily_sales_avg
FROM Orders o
JOIN OrderDetails od ON o.order_id = od.order_id
WHERE o.status IN ('Completed', 'Shipped');




--- subqueries

SELECT product_name, unit_price
FROM Products
WHERE unit_price > (
    SELECT AVG(unit_price) FROM Products
);


SELECT customer_name, total_spent
FROM (
    SELECT c.customer_name, SUM(od.quantity * od.unit_price) AS total_spent
    FROM Customers c
    JOIN Orders o ON c.customer_id = o.customer_id
    JOIN OrderDetails od ON o.order_id = od.order_id
    GROUP BY c.customer_name
) AS sub
WHERE total_spent > (
    SELECT AVG(total_sales) 
    FROM (
        SELECT SUM(od.quantity * od.unit_price) AS total_sales
        FROM Orders o
        JOIN OrderDetails od ON o.order_id = od.order_id
        GROUP BY o.customer_id
    ) AS avg_sales
);



SELECT product_name
FROM Products
WHERE product_id NOT IN (
    SELECT product_id
    FROM Inventory
    GROUP BY product_id
    HAVING SUM(quantity) = 0
);



SELECT supplier_name
FROM Suppliers
WHERE supplier_id = (
    SELECT supplier_id
    FROM Products
    GROUP BY supplier_id
    ORDER BY COUNT(product_id) DESC
    LIMIT 1
);


SELECT order_id
FROM OrderDetails
WHERE product_id = (
    SELECT product_id FROM Products WHERE product_name = 'LED TV' -------------------------------
);






SELECT product_name, total_quantity
FROM (
    SELECT p.product_id, p.product_name, p.category_id, SUM(i.quantity) AS total_quantity
    FROM Products p
    JOIN Inventory i ON p.product_id = i.product_id
    GROUP BY p.product_id, p.category_id
) AS sub
WHERE total_quantity < (
    SELECT AVG(total_quantity)
    FROM (
        SELECT p.category_id, SUM(i.quantity) AS total_quantity
        FROM Products p
        JOIN Inventory i ON p.product_id = i.product_id
        GROUP BY p.category_id
    ) AS cat_avg
);



SELECT customer_name
FROM Customers
WHERE customer_id NOT IN (
    SELECT DISTINCT customer_id
    FROM Orders
    WHERE order_date >= CURDATE() - INTERVAL 6 MONTH
);




SELECT product_name
FROM Products
WHERE product_id IN (
    SELECT product_id
    FROM Inventory
    GROUP BY product_id
    HAVING SUM(quantity) < 5
);




SELECT category_name, total_sales
FROM (
    SELECT c.category_name, SUM(od.quantity * od.unit_price) AS total_sales
    FROM Categories c
    JOIN Products p ON c.category_id = p.category_id
    JOIN OrderDetails od ON p.product_id = od.product_id
    GROUP BY c.category_name
) AS sub
ORDER BY total_sales DESC
LIMIT 1;






---- Inventory Replenishment Check



SELECT 
    p.product_id,
    p.product_name,
    SUM(i.quantity) AS current_quantity,
    p.reorder_level,
    s.supplier_name,
    s.contact_name,
    s.contact_phone,
    s.email
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
JOIN Suppliers s ON p.supplier_id = s.supplier_id
GROUP BY p.product_id, p.product_name, p.reorder_level,
         s.supplier_name, s.contact_name, s.contact_phone, s.email
HAVING current_quantity < p.reorder_level;





SELECT 
    p.product_id,
    p.product_name,
    SUM(i.quantity) AS current_quantity,
    p.reorder_level,
    s.supplier_name,
    s.contact_name,
    s.contact_phone,
    s.email
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
JOIN Suppliers s ON p.supplier_id = s.supplier_id
GROUP BY 
    p.product_id, 
    p.product_name, 
    p.reorder_level,
    s.supplier_name, 
    s.contact_name, 
    s.contact_phone, 
    s.email
HAVING 
    SUM(i.quantity) < p.reorder_level;




DELIMITER $$

CREATE PROCEDURE CheckReorderStatus(IN min_stock_threshold INT)
BEGIN
    SELECT 
        p.product_id,
        p.product_name,
        SUM(i.quantity) AS current_quantity,
        p.reorder_level,
        s.supplier_name,
        s.contact_name,
        s.contact_phone,
        s.email
    FROM Products p
    JOIN Inventory i ON p.product_id = i.product_id
    JOIN Suppliers s ON p.supplier_id = s.supplier_id
    GROUP BY 
        p.product_id, 
        p.product_name, 
        p.reorder_level,
        s.supplier_name, 
        s.contact_name, 
        s.contact_phone, 
        s.email
    HAVING 
        SUM(i.quantity) < 
        COALESCE(min_stock_threshold, p.reorder_level);
END$$

DELIMITER ;


CALL CheckReorderStatus(NULL);
CALL CheckReorderStatus(5);







--- Process New Shipment


DELIMITER $$

CREATE PROCEDURE ProcessInventoryReceipt(
    IN in_product_id INT,
    IN in_quantity_received INT,
    IN in_location_id INT,
    IN in_employee_id INT
)
BEGIN
    -- Step 1: Check if inventory record exists
    IF EXISTS (SELECT 1 FROM Inventory 
               WHERE product_id = in_product_id AND location_id = in_location_id) THEN

        -- Step 2: Update existing inventory
        UPDATE Inventory
        SET quantity = quantity + in_quantity_received
        WHERE product_id = in_product_id AND location_id = in_location_id;

    ELSE
        -- Step 3: Insert new inventory record if it does not exist
        INSERT INTO Inventory (product_id, location_id, quantity)
        VALUES (in_product_id, in_location_id, in_quantity_received);
    END IF;

    -- Step 4: Log the receipt transaction
    INSERT INTO Transactions (product_id, transaction_type, quantity, transaction_date, location_id, employee_id)
    VALUES (in_product_id, 'receiving', in_quantity_received, NOW(), in_location_id, in_employee_id);
END$$

DELIMITER ;


CALL ProcessInventoryReceipt(1, 15, 1, 101);



DELIMITER $$

CREATE PROCEDURE ProcessInventoryReceipt(
    IN in_product_id INT,
    IN in_quantity_received INT,
    IN in_location_id INT,
    IN in_employee_id INT
)
BEGIN
    -- Update existing inventory
    UPDATE Inventory
    SET quantity = quantity + in_quantity_received
    WHERE product_id = in_product_id
      AND location_id = in_location_id;

    -- Insert transaction log for receiving
    INSERT INTO Transactions (product_id, transaction_type, quantity, transaction_date, location_id, employee_id)
    VALUES (in_product_id, 'receiving', in_quantity_received, NOW(), in_location_id, in_employee_id);
END$$

DELIMITER ;

CALL ProcessInventoryReceipt(2, 10, 2, 102);







DELIMITER $$

CREATE PROCEDURE ProcessInventoryReceipt(
    IN in_product_id INT,
    IN in_quantity_received INT,
    IN in_location_id INT,
    IN in_employee_id INT,
    OUT out_new_stock_level INT
)
BEGIN
    -- Update existing inventory (if record exists)
    UPDATE Inventory
    SET quantity = quantity + in_quantity_received
    WHERE product_id = in_product_id
      AND location_id = in_location_id;

    -- Insert transaction log for receiving
    INSERT INTO Transactions (product_id, transaction_type, quantity, transaction_date, location_id, employee_id)
    VALUES (in_product_id, 'receiving', in_quantity_received, NOW(), in_location_id, in_employee_id);

    -- Get updated stock level
    SELECT quantity INTO out_new_stock_level
    FROM Inventory
    WHERE product_id = in_product_id
      AND location_id = in_location_id;
END$$

DELIMITER ;



CALL ProcessInventoryReceipt(1, 5, 1, 101, @new_stock);
SELECT @new_stock AS NewStockLevel;







----  Generate Low Stock Report

SELECT 
    p.product_id,
    p.product_name,
    c.category_name,
    SUM(i.quantity) AS current_stock,
    ROUND(
        SUM(i.quantity) / NULLIF((
            SELECT COALESCE(SUM(od.quantity) / 30, 0)
            FROM OrderDetails od
            JOIN Orders o ON od.order_id = o.order_id
            WHERE od.product_id = p.product_id
              AND o.order_date >= CURDATE() - INTERVAL 30 DAY
        ), 0), 2
    ) AS days_of_supply
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
JOIN Categories c ON p.category_id = c.category_id
WHERE (p.category_id = 1 OR 1 IS NULL) -- Replace 1 with category_id OR set NULL for all categories
GROUP BY p.product_id, p.product_name, c.category_name
ORDER BY current_stock ASC;

-- Simulated: WHERE (NULL IS NULL OR p.category_id = NULL)



CALL GenerateStockReport(NULL);
CALL GenerateStockReport(1);






SELECT 
    p.product_id,
    p.product_name,
    SUM(i.quantity) AS current_stock
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
GROUP BY p.product_id, p.product_name
ORDER BY current_stock ASC;  -- lowest stock first




SELECT 
    p.product_id,
    p.product_name,
    SUM(i.quantity) AS current_stock,
    ROUND(
        SUM(i.quantity) / NULLIF((
            SELECT COALESCE(SUM(od.quantity) / 30, 0)
            FROM OrderDetails od
            JOIN Orders o ON od.order_id = o.order_id
            WHERE od.product_id = p.product_id
              AND o.order_date >= CURDATE() - INTERVAL 30 DAY
        ), 0), 2
    ) AS days_of_supply
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
GROUP BY p.product_id, p.product_name
ORDER BY current_stock ASC;  -- lowest stock first



---- Current Stock Status


SELECT 
    p.product_id,
    p.product_name,
    c.category_name
FROM Products p
JOIN Categories c ON p.category_id = c.category_id;



SELECT 
    p.product_id,
    p.product_name,
    l.location_name,
    i.quantity AS current_stock
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
JOIN Locations l ON i.location_id = l.location_id;




SELECT 
    p.product_id,
    p.product_name,
    SUM(i.quantity) AS total_stock,
    p.reorder_level,
    CASE
        WHEN SUM(i.quantity) <= p.reorder_level THEN 'Y'
        ELSE 'N'
    END AS reorder_flag
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
GROUP BY p.product_id, p.product_name, p.reorder_level;


SELECT 
    p.product_id,
    p.product_name,
    SUM(i.quantity) AS total_stock,
    p.unit_price AS unit_cost,
    SUM(i.quantity * p.unit_price) AS inventory_value
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
GROUP BY p.product_id, p.product_name, p.unit_price;




---- Monthly Sales Performance


SELECT 
    YEAR(o.order_date) AS year,
    MONTH(o.order_date) AS month,
    SUM(od.quantity * od.unit_price) AS total_sales
FROM Orders o
JOIN OrderDetails od ON o.order_id = od.order_id
GROUP BY YEAR(o.order_date), MONTH(o.order_date)
ORDER BY year, month;


SELECT SUM(quantity) AS total_sales_quantity
FROM OrderDetails;


SELECT SUM(quantity * unit_price) AS total_revenue
FROM OrderDetails;



SELECT
    t.year,
    t.month,
    t.total_revenue,
    ROUND(((t.total_revenue - IFNULL(prev.total_revenue, 0)) / IFNULL(prev.total_revenue, t.total_revenue)) * 100, 2) AS pct_change
FROM
(
    SELECT 
        YEAR(o.order_date) AS year,
        MONTH(o.order_date) AS month,
        SUM(od.quantity * od.unit_price) AS total_revenue
    FROM Orders o
    JOIN OrderDetails od ON o.order_id = od.order_id
    GROUP BY YEAR(o.order_date), MONTH(o.order_date)
) t
LEFT JOIN
(
    SELECT 
        YEAR(o.order_date) AS year,
        MONTH(o.order_date) AS month,
        SUM(od.quantity * od.unit_price) AS total_revenue
    FROM Orders o
    JOIN OrderDetails od ON o.order_id = od.order_id
    GROUP BY YEAR(o.order_date), MONTH(o.order_date)
) prev
ON (t.year = prev.year AND t.month = prev.month + 1)
ORDER BY t.year, t.month;





SELECT 
    p.product_name,
    YEAR(o.order_date) AS year,
    MONTH(o.order_date) AS month,
    SUM(od.quantity) AS total_quantity_sold
FROM OrderDetails od
JOIN Orders o ON od.order_id = o.order_id
JOIN Products p ON od.product_id = p.product_id
GROUP BY p.product_name, YEAR(o.order_date), MONTH(o.order_date)
ORDER BY year, month, total_quantity_sold DESC;





---- Supplier information


SELECT 
    p.product_id,
    p.product_name,
    s.supplier_name,
    s.contact_name,
    s.contact_phone,
    s.email
FROM Products p
JOIN Suppliers s ON p.supplier_id = s.supplier_id;




SELECT 
    s.supplier_name,
    COUNT(p.product_id) AS total_products_supplied
FROM Suppliers s
LEFT JOIN Products p ON s.supplier_id = p.supplier_id
GROUP BY s.supplier_name;



SELECT 
    AVG(DATEDIFF(t.transaction_date, o.order_date)) AS avg_delivery_days
FROM Orders o
JOIN OrderDetails od ON o.order_id = od.order_id
JOIN Transactions t ON od.product_id = t.product_id
WHERE t.transaction_type = 'OUT';



SELECT 
    p.product_id,
    p.product_name,
    SUM(i.quantity) AS current_stock,
    p.reorder_level,
    ROUND((SUM(i.quantity) / p.reorder_level) * 100, 2) AS stock_availability_pct
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
GROUP BY p.product_id, p.product_name, p.reorder_level;






CREATE TABLE ProductPriceHistory (
    product_id INT,
    price DECIMAL(10,2),
    effective_date DATE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);


INSERT INTO ProductPriceHistory (product_id, price, effective_date) VALUES
(1, 24000, '2025-06-01'),
(1, 25000, '2025-07-01'),
(1, 26000, '2025-08-01'),
(2, 14500, '2025-06-15'),
(2, 15000, '2025-07-15');


SELECT 
    p.product_name,
    h.price,
    h.effective_date
FROM ProductPriceHistory h
JOIN Products p ON h.product_id = p.product_id
ORDER BY p.product_name, h.effective_date;




----   Customer Order History


SELECT 
    customer_id,
    customer_name,
    phone,
    email,
    location
FROM Customers
ORDER BY customer_name;



SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(od.quantity * od.unit_price), 2) AS total_order_value
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
LEFT JOIN OrderDetails od ON o.order_id = od.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_order_value DESC;




SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(od.quantity * od.unit_price), 2) AS total_order_value,
    ROUND(SUM(od.quantity * od.unit_price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
LEFT JOIN OrderDetails od ON o.order_id = od.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY avg_order_value DESC;




SELECT 
    c.customer_id,
    c.customer_name,
    MAX(o.order_date) AS last_order_date,
    DATEDIFF(CURDATE(), MAX(o.order_date)) AS days_since_last_order
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY days_since_last_order DESC;




SELECT 
    c.customer_id,
    c.customer_name,
    cat.category_name,
    COUNT(od.product_id) AS total_products_ordered
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN OrderDetails od ON o.order_id = od.order_id
JOIN Products p ON od.product_id = p.product_id
JOIN Categories cat ON p.category_id = cat.category_id
GROUP BY c.customer_id, c.customer_name, cat.category_name
ORDER BY c.customer_id, total_products_ordered DESC;






---- Inventory Aging Report



SELECT 
    p.product_id,
    p.product_name
FROM Products p
LEFT JOIN OrderDetails od ON p.product_id = od.product_id
LEFT JOIN Orders o ON od.order_id = o.order_id
GROUP BY p.product_id, p.product_name
HAVING MAX(o.order_date) IS NULL OR MAX(o.order_date) < DATE_SUB(CURDATE(), INTERVAL 90 DAY);






SELECT 
    p.product_id,
    p.product_name,
    DATEDIFF(CURDATE(), MIN(t.transaction_date)) AS days_in_inventory
FROM Products p
JOIN Transactions t ON p.product_id = t.product_id
WHERE t.transaction_type = 'IN'
GROUP BY p.product_id, p.product_name
HAVING days_in_inventory > 180;





SELECT 
    p.product_id,
    p.product_name,
    SUM(i.quantity) AS total_quantity,
    p.unit_price,
    SUM(i.quantity) * p.unit_price AS inventory_value
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
JOIN Transactions t ON p.product_id = t.product_id AND t.transaction_type = 'IN'
GROUP BY p.product_id, p.product_name, p.unit_price
HAVING DATEDIFF(CURDATE(), MIN(t.transaction_date)) > 180;






SELECT 
    p.product_id,
    p.product_name,
    SUM(i.quantity) AS total_quantity,
    p.unit_price,
    DATEDIFF(CURDATE(), MIN(t.transaction_date)) AS days_in_inventory,
    CASE
        WHEN DATEDIFF(CURDATE(), MIN(t.transaction_date)) > 180 
             OR SUM(i.quantity) > 2 * p.reorder_level THEN 'Discount/Clearance'
        ELSE 'OK'
    END AS suggested_action
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
JOIN Transactions t ON p.product_id = t.product_id AND t.transaction_type = 'IN'
GROUP BY p.product_id, p.product_name, p.unit_price, p.reorder_level;

