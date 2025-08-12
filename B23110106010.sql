
CREATE DATABASE CarShowroomDB;

CREATE TABLE Customers(
    CustomerID SERIAL PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50),
    JoinDate DATE
);

CREATE TABLE Cars(
    CarID SERIAL PRIMARY KEY,
    Model VARCHAR(100),
    Brand VARCHAR(50),
    Year INT,
    Price NUMERIC(12,2),
    Color VARCHAR(30),
    InventoryCount INT
);

CREATE TABLE Salespersons(
    SalespersonID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Department VARCHAR(50),
    HireDate DATE
);

CREATE TABLE Sales(
    SaleID SERIAL PRIMARY KEY,
    CustomerID INT REFERENCES Customers(CustomerID),
    CarID INT REFERENCES Cars(CarID),
    SaleDate DATE,
    SalePrice NUMERIC(12,2),
    SalespersonID INT REFERENCES Salespersons(SalespersonID)
);

CREATE TABLE ServiceRecords(
    RecordID SERIAL PRIMARY KEY,
    CarID INT REFERENCES Cars(CarID),
    ServiceDate DATE,
    ServiceType VARCHAR(50),
    Cost NUMERIC(10,2),
    TechnicianID INT
);


-- Customers
INSERT INTO Customers(CustomerName, City, State, JoinDate) VALUES
('David Kim', 'Seoul', 'Seoul', '2021-03-18'),
('Mina Park', 'Busan', 'Busan', '2020-04-25'),
('Jung Soo', 'Incheon', 'Incheon', '2022-09-03'),
('Yuna Lee', 'Daejeon', 'Chungcheong', '2019-10-16'),
('Jihoon Cho', 'Gwangju', 'Gwangju', '2023-02-10'),
('Eunji Hong', 'Daegu', 'Daegu', '2021-11-14'),
('Kyungho Kang', 'Ulsan', 'Ulsan', '2022-05-20'),
('Jiwon Yoo', 'Jeonju', 'Jeollabuk-do', '2020-08-01');

-- Cars
INSERT INTO Cars(Model, Brand, Year, Price, Color, InventoryCount) VALUES
('Sonata N-Line', 'Hyundai', 2023, 43000, 'Silver', 4),
('Kona Electric', 'Hyundai', 2022, 38000, 'Blue', 2),
('Tucson Hybrid', 'Hyundai', 2023, 48000, 'Green', 5),
('Kia Sorento', 'Kia', 2022, 62000, 'Black', 3),
('Stinger GT', 'Kia', 2023, 54000, 'Red', 6),
('Soul EV', 'Kia', 2021, 32000, 'Yellow', 1),
('Niro PHEV', 'Kia', 2022, 41000, 'White', 3),
('Optima Plug-in Hybrid', 'Kia', 2023, 46000, 'Gray', 2),
('Genesis G70', 'Genesis', 2021, 56000, 'Black', 1),
('Genesis GV80', 'Genesis', 2023, 88000, 'White', 2);

-- Salespersons
INSERT INTO Salespersons(Name, Department, HireDate) VALUES
('Hyunho Choi', 'SUV Sales', '2017-05-10'),
('Sujin Lim', 'Sedan Sales', '2018-09-25'),
('Jiwon Han', 'Luxury Sales', '2019-02-14'),
('Youngsoo Park', 'SUV Sales', '2021-06-05');

-- Sales
INSERT INTO Sales(CustomerID, CarID, SaleDate, SalePrice, SalespersonID) VALUES
(1, 1, '2023-04-20', 42000, 2),
(2, 4, '2022-11-14', 60000, 1),
(3, 5, '2023-06-30', 53500, 1),
(4, 9, '2021-12-10', 57000, 3),
(5, 2, '2023-08-07', 37500, 2),
(6, 3, '2022-03-15', 48500, 2),
(7, 7, '2023-08-20', 40000, 4),
(8, 10, '2023-07-03', 88000, 3),
(2, 6, '2022-06-17', 33000, 1),
(1, 8, '2023-09-15', 45000, 4),
(3, 1, '2023-10-10', 43000, 2),
(4, 4, '2022-08-22', 62000, 1);

-- ServiceRecords
INSERT INTO ServiceRecords(CarID, ServiceDate, ServiceType, Cost, TechnicianID) VALUES
(1, '2023-07-10', 'Oil Change', 100, 101),
(2, '2023-05-18', 'Tire Replacement', 900, 102),
(3, '2023-09-25', 'Brake Service', 450, 103),
(4, '2022-12-12', 'Engine Overhaul', 2400, 104),
(5, '2023-11-05', 'Battery Replacement', 350, 105),
(6, '2022-11-01', 'Oil Change', 110, 101),
(7, '2023-10-10', 'Transmission Repair', 2000, 106),
(8, '2023-09-25', 'Brake Service', 500, 103),
(9, '2023-06-05', 'Paint Job', 1600, 107),
(10, '2023-04-12', 'Engine Overhaul', 2800, 104);


-- Part 1: Basic Aggregate Functions

-- Total number of customers
SELECT COUNT(*) AS TotalCustomers FROM Customers;

-- Average sale price of all car sales
SELECT AVG(SalePrice) AS AverageSalePrice FROM Sales;

-- Most expensive car ever sold
SELECT MAX(SalePrice) AS MaxSalePrice FROM Sales;

-- Total inventory count of all cars
SELECT SUM(InventoryCount) AS TotalInventory FROM Cars;

-- Earliest and most recent sale dates
SELECT MIN(SaleDate) AS EarliestSale, MAX(SaleDate) AS LatestSale FROM Sales;

-- Part 2: GROUP BY Exercises

-- Count models per brand
SELECT Brand, COUNT(*) AS ModelCount
FROM Cars
GROUP BY Brand;

-- Total sales amount for each salesperson
SELECT s.SalespersonID, sp.Name, SUM(s.SalePrice) AS TotalSales
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY s.SalespersonID, sp.Name;

-- Average sale price for each car model
SELECT c.Model, AVG(s.SalePrice) AS AvgSalePrice
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model;

-- Average service cost per service type
SELECT ServiceType, AVG(Cost) AS AvgServiceCost
FROM ServiceRecords
GROUP BY ServiceType;

-- Count of cars by brand and color
SELECT Brand, Color, COUNT(*) AS CarCount
FROM Cars
GROUP BY Brand, Color;

-- Clause Exercises

-- Brands with more than 5 models
SELECT Brand, COUNT(*) AS ModelCount
FROM Cars
GROUP BY Brand
HAVING COUNT(*) > 5;

-- Models sold more than 10 times
SELECT c.Model, COUNT(*) AS SaleCount
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model
HAVING COUNT(*) > 10;

-- Salespersons with avg sale price > 50000
SELECT sp.Name, AVG(s.SalePrice) AS AvgSalePrice
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY sp.Name
HAVING AVG(s.SalePrice) > 50000;

-- Months with more than 20 sales
SELECT EXTRACT(MONTH FROM SaleDate) AS SaleMonth, COUNT(*) AS SaleCount
FROM Sales
GROUP BY EXTRACT(MONTH FROM SaleDate)
HAVING COUNT(*) > 20;

-- Service types with avg cost > 500
SELECT ServiceType, AVG(Cost) AS AvgCost
FROM ServiceRecords
GROUP BY ServiceType
HAVING AVG(Cost) > 500;
