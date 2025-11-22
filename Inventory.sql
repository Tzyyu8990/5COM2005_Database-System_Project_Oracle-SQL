DROP TABLE OrderDetails;
DROP TABLE Product_SalesOrder;
DROP TABLE SalesOrder;
DROP TABLE Customer;
DROP TABLE Product;
DROP TABLE Categories;
DROP TABLE Supplier;

/*
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
*/

CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR2 (100) NOT NULL,
    Description VARCHAR2 (255)
);


CREATE TABLE Supplier (
    SupplierID INT Primary KEY,
    SupplierName VARCHAR2 (100) NOT NULL,
    ContactNumber VARCHAR2 (20) NOT NULL,
    Address VARCHAR2 (255) NOT NULL
);


CREATE TABLE Product (
    ProductID INT Primary KEY,
    ProductName VARCHAR2 (100) NOT NULL,
    UnitPrice DECIMAL (10,2) NOT NULL,
    StockQuantity INT NOT NULL,
    MinStockLevel INT NOT NULL,
    SupplierID INT,
    CONSTRAINT fk_product_supplier
        FOREIGN KEY (SupplierID) REFERENCES Supplier (SupplierID),
    CategoryID INT,
    CONSTRAINT fk_product_category
        FOREIGN KEY (CategoryID) REFERENCES Categories (CategoryID)
);


CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR2 (100) NOT NULL,
    PhoneNumber VARCHAR2 (20) NOT NULL,
    Email VARCHAR2 (100) NOT NULL,
    Address VARCHAR2 (255) NOT NULL
);


CREATE TABLE SalesOrder (
    SalesOrderID INT PRIMARY KEY,
    SalesOrderDate DATE NOT NULL,
    TotalAmount DECIMAL (10,2) NOT NULL,
    CustomerID INT,
    CONSTRAINT fk_salesorder_customer
        FOREIGN KEY (CustomerID) REFERENCES Customer (CustomerID)
);


CREATE TABLE Product_SalesOrder (
    ProductID INT,
    SalesOrderID INT,
    CONSTRAINT pk_product_salesorder PRIMARY KEY (ProductID, SalesOrderID),
    CONSTRAINT fk_ps_product
        FOREIGN KEY (ProductID) REFERENCES Product (ProductID),
    CONSTRAINT fk_ps_salesorder
        FOREIGN KEY (SalesOrderID) REFERENCES SalesOrder (SalesOrderID)
);


CREATE TABLE OrderDetails (
    OrderDetailsID INT PRIMARY KEY,
    Quantity INT Not NULL,
    UnitPrice DECIMAL (10,2) NOT NULL,
    Subtotal DECIMAL (10,2) NOT NULL,
    SalesOrderID INT,
    CONSTRAINT fk_orderdetails_salesorder
        FOREIGN KEY (SalesOrderID) REFERENCES SalesOrder (SalesOrderID),
    ProductID INT,
    CONSTRAINT fk_orderdetails_product
        FOREIGN KEY (ProductID) REFERENCES Product (ProductID)
);







/*
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
*/


/*
Categories TABLE
*/
INSERT INTO Categories (CategoryID, CategoryName, Description)
VALUES 
    (1234, 'Beverage', 'type of CHAGEE beverages'),
    (4567, 'Ingredients', 'Raw materials used to prepare CHAGEE drinks'),
    (8910, 'Topping', 'toppings and extras for beverages');


/*
SUPPLIER TABLE
*/
INSERT INTO Supplier (SupplierID, SupplierName, ContactNumber, Address)
VALUES 
    (1112,'CHAGEE Ingredient Supplier', '012-1234567', '123 jalan 12/1 Subang Jaya'),
    (1314,'Premium Tea Leaves Co.', '013-2345678', '234 jalan 13/1 Petaling Jaya');

/*
Product TABLE
*/
INSERT INTO Product (ProductID, ProductName, CategoryID, UnitPrice, StockQuantity, MinStockLevel, SupplierID)
VALUES
    (5123, 'Jasmine Green Milk Tea Powder', 1234, 12.90, 120, 20,1112),
    (5234, 'Brown Sugar Pearl Milk Tea Powder', 1234, 14.90, 95, 15, 1112),
    (5345, 'Premium Oolong Tea Leaves 1KG', 4567, 80.00, 25, 5, 1314),
    (5456, 'Brown Sugar Pearls', 8910, 5.00, 30, 8, 1112),
    (5457, 'Konjac Ball', 8910, 6.00, 5, 10, 1112),
    (5458, 'Milk', 1234, 14.00, 6, 15, 1112);

/*
Customer TABLE
*/

INSERT INTO Customer (CustomerID, CustomerName, PhoneNumber, Email, Address)
VALUES
    (1123, 'Alvin Lim', '017-8888901', 'Alvin05@gmail.com', '105 Jalan 11/1 Kuala Lumper'),
    (2234, 'Bryan', '013-4777827', 'Bryan103@gmail.com', '209 Jalan 13/1 Petaling Jaya'),
    (3345, 'Kumar', '016-5559900', 'Kumar12@gmail.com', '34 Jalan 2/1 Subang Jaya');


/*
SalesOrder TABLE
*/

INSERT INTO SalesOrder (SalesOrderID, SalesOrderDate, TotalAmount, CustomerID)
VALUES
    (1516, To_DATE('2025-05-01', 'YYYY-MM-DD'), 30.80, 1123),
    (1718, To_DATE('2025-08-10', 'YYYY-MM-DD'), 12.90, 2234),
    (1920, To_DATE('2025-11-24', 'YYYY-MM-DD'), 29.80, 3345);
    
/*
OrderDetails TABLE
*/

INSERT INTO OrderDetails (OrderDetailsID, SalesOrderID, ProductID, Quantity, UnitPrice, Subtotal)
VALUES
    (2221, 1516, 5123, 2, 12.90, 25.80),
    (2222, 1516, 5456, 1, 5.00, 5.00),
    (2223, 1718, 5123, 1, 12.90, 12.90),
    (2224, 1920, 5234, 2, 14.90, 29.80);

/*
Product_SalesOrder TABLE
*/

INSERT INTO Product_SalesOrder (ProductID, SalesOrderID)
VALUES
    (5123, 1516),
    (5456, 1516),
    (5123, 1718);





/*
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
*/


/*
READ operations
*/
SELECT
    CustomerID,
    CustomerName,
    PhoneNumber
FROM Customer;


/*
UPDATE operations
*/
UPDATE Product
SET StockQuantity = StockQuantity - 5
WHERE ProductID = 5123;


/*
DELETE operations
*/
DELETE FROM Product
WHERE ProductID = 5457;


/*
JOIN operations
*/
SELECT P.ProductName, S.SupplierName
FROM Product P
JOIN Supplier S
ON P.SupplierID = S.SupplierID;


/*
JOIN operations: Junction Table
*/
SELECT PS.SalesOrderID, P.ProductName
FROM Product_SalesOrder PS
JOIN Product P
ON PS.ProductID = P.ProductID
WHERE PS.SalesOrderID = 1516;

/*
Display order
*/
SELECT
    SO.SalesOrderID,
    C.CustomerName,
    SO.SalesOrderDate,
    SO.TotalAmount
FROM SalesOrder SO
JOIN Customer C
ON SO.CustomerID = C.CustomerID;


/*
business-oriented query
*/
SELECT 
    ProductName,
    StockQuantity,
    MinStockLevel
FROM Product
WHERE StockQuantity <= MinStockLevel;



