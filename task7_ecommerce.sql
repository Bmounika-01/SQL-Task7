USE ecommerce_db;

-----------------------------------------------------------------------------
-- create a VIEW(show all user orders with payment)
----------------------------------------------------------------------------
CREATE VIEW UserOrderPayments AS
SELECT u.name AS user_name, o.order_id, o.order_date, p.amount
FROM Users u
JOIN Orders o ON u.user_id = o.user_id
JOIN Payments p ON o.order_id = p.order_id;

SELECT * FROM UserOrderPayments;


-----------------------------------------------------------------------------
-- create a VIEW(total spent by each user)
-----------------------------------------------------------------------------
CREATE VIEW TotalSpentByUser AS
SELECT u.user_id, u.name, SUM(p.amount) AS total_spent
FROM Users u
JOIN Orders o ON u.user_id = o.user_id
JOIN Payments p ON o.order_id = p.order_id
GROUP BY u.user_id, u.name;

SELECT * FROM TotalSpentByUser ORDER BY total_spent DESC;

-----------------------------------------------------------------------------
-- create a VIEW(products in stock only)
-----------------------------------------------------------------------------
CREATE VIEW AvailableProducts AS
SELECT product_id, name, price, stock
FROM Products
WHERE stock > 0;

SELECT * FROM AvailableProducts;

------------------------------------------------------------------------------
-- create a secure VIEW(hide user passwords)
------------------------------------------------------------------------------
CREATE VIEW UserPublicInfo AS
SELECT user_id, name, email, created_at
FROM Users;

SELECT * FROM UserPublicInfo;

------------------------------------------------------------------------------
-- create a VIEW(check option)
------------------------------------------------------------------------------
CREATE VIEW AffordableProducts AS
SELECT * FROM Products
WHERE price < 2000
WITH CHECK OPTION;

SELECT * FROM AffordableProducts;