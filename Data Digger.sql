mysql> USE man4;
Database changed
mysql> SHOW TABLES;
+----------------+
| Tables_in_man4 |
+----------------+
| departments    |
| employees      |
+----------------+
2 rows in set (0.331 sec)

mysql> CREATE TABLE Customers (
    ->     CustomerID INT PRIMARY KEY,
    ->     Name VARCHAR(100),
    ->     Email VARCHAR(100),
    ->     Address VARCHAR(255)
    -> );
Query OK, 0 rows affected (0.573 sec)

mysql>
mysql> CREATE TABLE Orders (
    ->     OrderID INT PRIMARY KEY,9
    ->     CustomerID INT,
    ->     OrderDate DATE,
    ->     TotalAmount DECIMAL(10,2),
    ->     FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
    -> );
Query OK, 0 rows affected (0.513 sec)

mysql>
mysql> CREATE TABLE Products (
    ->     ProductID INT PRIMARY KEY,
    ->     ProductName VARCHAR(100),
    ->     Price DECIMAL(10,2),
    ->     Stock INT
    -> );
Query OK, 0 rows affected (0.201 sec)

mysql>
mysql> CREATE TABLE OrderDetails (
    ->     OrderDetailID INT PRIMARY KEY,
    ->     OrderID INT,
    ->     ProductID INT,
    ->     Quantity INT,
    ->     SubTotal DECIMAL(10,2),
    ->     FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    ->     FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
    -> );
Query OK, 0 rows affected (0.839 sec)

mysql> INSERT INTO Customers VALUES
    -> (1,'Ram','ram@gmail.com','123 Green valley'),
    -> (2,'Man','man@gmail.com','B28 Yamuna Society'),
    -> (3,'Shyam','shyam@gmail.com','45 Lake city'),
    -> (4,'Gopi','gopi@gmail.com','55 Swastik Recidency'),
    -> (5,'Radha','radha@gmail.com','B28 Swastik Recidency');
Query OK, 5 rows affected (0.397 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM Customers;
+------------+-------+-----------------+-----------------------+
| CustomerID | Name  | Email           | Address               |
+------------+-------+-----------------+-----------------------+
|          1 | Ram   | ram@gmail.com   | 123 Green valley      |
|          2 | Man   | man@gmail.com   | B28 Yamuna Society    |
|          3 | Shyam | shyam@gmail.com | 45 Lake city          |
|          4 | Gopi  | gopi@gmail.com  | 55 Swastik Recidency  |
|          5 | Radha | radha@gmail.com | B28 Swastik Recidency |
+------------+-------+-----------------+-----------------------+
5 rows in set (0.010 sec)

mysql> UPDATE Customers SET Address = '9 Vrindavan Valley' WHERE CustomerID = 3;
Query OK, 1 row affected (0.125 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM Customers WHERE CustomerID = 3;
+------------+-------+-----------------+----------------+
| CustomerID | Name  | Email           | Address        |
+------------+-------+-----------------+----------------+
|          3 | Shyam | shyam@gmail.com |9VrindavanValley|
+------------+-------+-----------------+----------------+
1 row in set (0.006 sec)

mysql>
mysql> DELETE FROM Customers WHERE CustomerID = 4;
Query OK, 1 row affected (0.074 sec)

mysql> SELECT * FROM Customers;
+------------+-------+-----------------+-----------------------+
| CustomerID | Name  | Email           | Address               |
+------------+-------+-----------------+-----------------------+
|          1 | Ram   | ram@gmail.com   | 123 Green valley      |
|          2 | Man   | man@gmail.com   | B28 Yamuna Society    |
|          3 | Shyam | shyam@gmail.com | 999 New Street        |
|          5 | Radha | radha@gmail.com | B28 Swastik Recidency |
+------------+-------+-----------------+-----------------------+
4 rows in set (0.011 sec)

mysql> SELECT * FROM Customers WHERE Name = 'Ram';
+------------+------+---------------+------------------+
| CustomerID | Name | Email         | Address          |
+------------+------+---------------+------------------+
|          1 | Ram  | ram@gmail.com | 123 Green valley |
+------------+------+---------------+------------------+
1 row in set (0.176 sec)

mysql> INSERT INTO Orders VALUES
    -> (101, 1, CURDATE(), 1500),
    -> (102, 2, CURDATE() - INTERVAL 10 DAY, 2200),
    -> (103, 3, CURDATE() - INTERVAL 40 DAY, 800),
    -> (104, 1, CURDATE() - INTERVAL 5 DAY, 1200),
    -> (105, 4, CURDATE() - INTERVAL 20 DAY, 3000);
ERROR 1452 (23000): Cannot add or update a child row: a foreign key constraint fails (`man4`.`orders`, CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `customers` (`CustomerID`))
mysql> INSERT INTO Orders VALUES
    -> (101, 1, CURDATE(), 1500),
    -> (102, 2, CURDATE() - INTERVAL 10 DAY, 2200),
    -> (103, 3, CURDATE() - INTERVAL 40 DAY, 800),
    -> (104, 1, CURDATE() - INTERVAL 5 DAY, 1200),
    -> (105, 5, CURDATE() - INTERVAL 20 DAY, 3000);
Query OK, 5 rows affected (0.125 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM Orders WHERE CustomerID = 1;
+---------+------------+------------+-------------+
| OrderID | CustomerID | OrderDate  | TotalAmount |
+---------+------------+------------+-------------+
|     101 |          1 | 2025-10-06 |     1500.00 |
|     104 |          1 | 2025-10-01 |     1200.00 |
+---------+------------+------------+-------------+
2 rows in set (0.014 sec)

mysql> UPDATE Orders SET TotalAmount = 1800 WHERE OrderID = 104;
Query OK, 1 row affected (0.129 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM Orders WHERE OrderID = 104;
+---------+------------+------------+-------------+
| OrderID | CustomerID | OrderDate  | TotalAmount |
+---------+------------+------------+-------------+
|     104 |          1 | 2025-10-01 |     1800.00 |
+---------+------------+------------+-------------+
1 row in set (0.008 sec)

mysql>
mysql> DELETE FROM Orders WHERE OrderID = 103;
Query OK, 1 row affected (0.120 sec)

mysql> SELECT * FROM Orders;
+---------+------------+------------+-------------+
| OrderID | CustomerID | OrderDate  | TotalAmount |
+---------+------------+------------+-------------+
|     101 |          1 | 2025-10-06 |     1500.00 |
|     102 |          2 | 2025-09-26 |     2200.00 |
|     104 |          1 | 2025-10-01 |     1800.00 |
|     105 |          5 | 2025-09-16 |     3000.00 |
+---------+------------+------------+-------------+
4 rows in set (0.007 sec)

mysql> SELECT * FROM Orders WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;
+---------+------------+------------+-------------+
| OrderID | CustomerID | OrderDate  | TotalAmount |
+---------+------------+------------+-------------+
|     101 |          1 | 2025-10-06 |     1500.00 |
|     102 |          2 | 2025-09-26 |     2200.00 |
|     104 |          1 | 2025-10-01 |     1800.00 |
|     105 |          5 | 2025-09-16 |     3000.00 |
+---------+------------+------------+-------------+
4 rows in set (0.097 sec)

mysql> SELECT
    ->     MAX(TotalAmount) AS Highest,
    ->     MIN(TotalAmount) AS Lowest,
    ->     AVG(TotalAmount) AS Average
    -> FROM Orders;
+---------+---------+-------------+
| Highest | Lowest  | Average     |
+---------+---------+-------------+
| 3000.00 | 1500.00 | 2125.000000 |
+---------+---------+-------------+
1 row in set (0.145 sec)

mysql> INSERT INTO Products VALUES
    -> (201, 'Laptop', 55000, 10),
    -> (202, 'Smartphone', 18000, 25),
    -> (203, 'Headphones', 1200, 0),
    -> (204, 'Keyboard', 700, 15),
    -> (205, 'Monitor', 9000, 5);
Query OK, 5 rows affected (0.133 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM Products ORDER BY Price DESC;
+-----------+-------------+----------+-------+
| ProductID | ProductName | Price    | Stock |
+-----------+-------------+----------+-------+
|       201 | Laptop      | 55000.00 |    10 |
|       202 | Smartphone  | 18000.00 |    25 |
|       205 | Monitor     |  9000.00 |     5 |
|       203 | Headphones  |  1200.00 |     0 |
|       204 | Keyboard    |   700.00 |    15 |
+-----------+-------------+----------+-------+
5 rows in set (0.012 sec)

mysql> UPDATE Products SET Price = 60000 WHERE ProductID = 201;
Query OK, 1 row affected (0.126 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM Products WHERE ProductID = 201;
+-----------+-------------+----------+-------+
| ProductID | ProductName | Price    | Stock |
+-----------+-------------+----------+-------+
|       201 | Laptop      | 60000.00 |    10 |
+-----------+-------------+----------+-------+
1 row in set (0.008 sec)

mysql>
mysql> DELETE FROM Products WHERE Stock = 0;
Query OK, 1 row affected (0.130 sec)

mysql> SELECT * FROM Products;
+-----------+-------------+----------+-------+
| ProductID | ProductName | Price    | Stock |
+-----------+-------------+----------+-------+
|       201 | Laptop      | 60000.00 |    10 |
|       202 | Smartphone  | 18000.00 |    25 |
|       204 | Keyboard    |   700.00 |    15 |
|       205 | Monitor     |  9000.00 |     5 |
+-----------+-------------+----------+-------+
4 rows in set (0.011 sec)

mysql> SELECT * FROM Products WHERE Price BETWEEN 500 AND 2000;
+-----------+-------------+--------+-------+
| ProductID | ProductName | Price  | Stock |
+-----------+-------------+--------+-------+
|       204 | Keyboard    | 700.00 |    15 |
+-----------+-------------+--------+-------+
1 row in set (0.010 sec)

mysql> SELECT
    ->     MAX(Price) AS MostExpensive,
    ->     MIN(Price) AS Cheapest
    -> FROM Products;
+---------------+----------+
| MostExpensive | Cheapest |
+---------------+----------+
|      60000.00 |   700.00 |
+---------------+----------+
1 row in set (0.011 sec)

mysql> INSERT INTO OrderDetails VALUES
    -> (301, 101, 201, 1, 55000),
    -> (302, 102, 202, 2, 36000),
    -> (303, 104, 204, 3, 2100),
    -> (304, 105, 205, 1, 9000),
    -> (305, 101, 202, 1, 18000);
Query OK, 5 rows affected (0.144 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM OrderDetails WHERE OrderID = 101;
+---------------+---------+-----------+----------+----------+
| OrderDetailID | OrderID | ProductID | Quantity | SubTotal |
+---------------+---------+-----------+----------+----------+
|           301 |     101 |       201 |        1 | 55000.00 |
|           305 |     101 |       202 |        1 | 18000.00 |
+---------------+---------+-----------+----------+----------+
2 rows in set (0.012 sec)

mysql> SELECT SUM(SubTotal) AS TotalRevenue FROM OrderDetails;
+--------------+
| TotalRevenue |
+--------------+
|    120100.00 |
+--------------+
1 row in set (0.011 sec)

mysql> SELECT ProductID, SUM(Quantity) AS TotalOrdered
    -> FROM OrderDetails
    -> GROUP BY ProductID
    -> ORDER BY TotalOrdered DESC
    -> ;
+-----------+--------------+
| ProductID | TotalOrdered |
+-----------+--------------+
|       202 |            3 |
|       204 |            3 |
|       201 |            1 |
|       205 |            1 |
+-----------+--------------+
4 rows in set (0.085 sec)

mysql> SELECT COUNT(*) AS TimesSold FROM OrderDetails WHERE ProductID = 202;
+-----------+
| TimesSold |
+-----------+
|         2 |
+-----------+
1 row in set (0.084 sec)

mysql>