Question 1: Achieving 1NF
To transform the ProductDetail table into First Normal Form (1NF), you need to break down the Products column's repeating groups into individual rows. This process can be done using a combination of string manipulation and joins, depending on the specific SQL dialect you are using (e.g., MySQL, PostgreSQL, SQL Server).
PostgreSQL/SQL Server (using string splitting)
SELECT
    OrderID,
    CustomerName,
    UNNEST(string_to_array(Products, ', ')) AS SingleProduct
FROM
    ProductDetail;
Question 2: Achieving 2NF
To achieve Second Normal Form (2NF), you need to remove the partial dependency where CustomerName depends only on a part of the primary key (OrderID). The solution is to decompose the original table into two separate tables: one for order details and one for customer information.
Question 1: Achieving 1NF
To transform the ProductDetail table into First Normal Form (1NF), you need to break down the Products column's repeating groups into individual rows. This process can be done using a combination of string manipulation and joins, depending on the specific SQL dialect you are using (e.g., MySQL, PostgreSQL, SQL Server).

Here is a general approach using common SQL functions.

PostgreSQL/SQL Server (using string splitting)

SQL

SELECT
    OrderID,
    CustomerName,
    UNNEST(string_to_array(Products, ', ')) AS SingleProduct
FROM
    ProductDetail;
string_to_array: This function splits the Products string into an array of strings using the comma and space (, ) as a delimiter.

UNNEST: This function expands the array into separate rows, with each element in the array becoming a new row.

Question 2: Achieving 2NF
To achieve Second Normal Form (2NF), you need to remove the partial dependency where CustomerName depends only on a part of the primary key (OrderID). The solution is to decompose the original table into two separate tables: one for order details and one for customer information.

Here is the SQL to create and populate the two new tables from the original OrderDetails table.

Step 1: Create the Orders Table

This table will hold the unique customer information, with OrderID as the primary key.
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(255)
);

INSERT INTO Orders (OrderID, CustomerName)
SELECT DISTINCT OrderID, CustomerName
FROM OrderDetails;
Step 2: Create the OrderItems Table

This table will hold the details of each product within an order. The primary key will be a composite key of (OrderID, Product), and it will contain a foreign key relationship to the Orders table.
CREATE TABLE OrderItems (
    OrderID INT,
    Product VARCHAR(255),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

INSERT INTO OrderItems (OrderID, Product, Quantity)
SELECT OrderID, Product, Quantity
FROM OrderDetails;



