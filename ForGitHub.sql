-- 1. What is the name of the table that holds the items Northwind sells?
-- (A1) Currently I belive the name is called products that holds all the items
-- select * FROM products; 

-- 2. Write a query to list the product id, product name, and unit price of every 
-- product. 
-- select productId, productName, unitPrice from products;

-- 3. Write a query to list the product id, product name, and unit price of every 
-- product.  Except this time, order then in ascending order by price. 
-- select productId, productName, unitPrice from products ORDER BY unitprice;
-- In order to sort by ASC you need to specify this by having an ORDER BY

-- 4. What are the products that we carry where the unit price is $7.50 or less?   
-- select productId, productName, unitPrice from products WHERE unitprice <= 7.5;
-- We need a where because where acts like a filter for our unitprice

-- 5. What are the products that we carry where we have at least 100 units on hand?  
-- Order them in descending order by price.  
-- select * from products where UnitsInStock > 100;

-- 6. What are the products that we carry where we have at least 100 units on hand?  
-- Order them in descending order by price.   If two or more have the same price, list 
-- those in ascending order by product name. 
-- select * from products where UnitsInStock > 100 order by unitprice desc, ProductName asc;
-- In order to stack order by's we need to do it in order JUST LIKE THE COMPARATOR FROM JAVA

-- 7. What are the products that we carry where we have no units on hand, but 1 or 
-- more units of them on backorder?  Order them by product name. 
-- select * from products where UnitsInStock = 0 and UnitsOnOrder > 0 order by ProductName;
-- we use ANDs to combine conditions

-- 8. What is the name of the table that holds the types (categories) of the items 
-- Northwind sells? 
-- select * from categories;

-- 9. Write a query that lists all of the columns and all the rows of the categories table?  
-- What is the category id of seafood? 
-- select * from categories; and catagory id for seafood is 8

-- 10. Examine the Products table.  How does it identify the type (category) of each item 
-- sold?  Write a query to list all of the seafood items we carry. 
-- select * from products where CategoryID = 8;
-- NICE segway into this since we know the ID of seadfood is 8 we can filter that with our products

-- 11. What are the first and last names of all of the Northwind employees? 
-- select FirstName, LastName from employees;
-- to filter through a list we use commas

-- 12. What employees have "manager" in their titles? 
-- select * from employees where Title like '%manager%';
-- TWO things one we add like which functions like a .contains checks the var chars to see if there it contains manger
-- SECOND we use % specifing that the order doesn't matter

-- 13. List the distinct job titles in employees. 
-- select distinct Title from employees;
-- we add distinct to specify

-- 14. What employees have a salary that is between $200 0 and $2500? 
-- select * from employees where salary between 200 and 2500;
-- we use between to as a way of specifying this data

-- 15. List all the information about all of Northwind's suppliers. 
-- select * from suppliers;

-- 16. Examine the Products table.  How do you know what supplier supplies each 
-- product?  Write a query to list all the items that  "Tokyo Traders" supplies to 
-- Northwind 
-- select * from products where SupplierID = 4;