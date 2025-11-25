DROP DATABASE IF EXISTS luxury_dealership;
CREATE DATABASE luxury_dealership;
USE luxury_dealership;

CREATE TABLE dealerships (
    dealership_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    address VARCHAR(100),
    phone VARCHAR(20)
);

CREATE TABLE vehicles (
    VIN VARCHAR(20) PRIMARY KEY,
    make VARCHAR(30),
    model VARCHAR(30),
    vehicleType VARCHAR(30),
    price DECIMAL(10,2),
    sold BOOLEAN DEFAULT 0
);

CREATE TABLE inventory (
    dealership_id INT,
    VIN VARCHAR(20),
    FOREIGN KEY (dealership_id) REFERENCES dealerships(dealership_id),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);

CREATE TABLE sales_contracts (
    contract_id INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR(20),
    sale_date DATE,
    price DECIMAL(10,2),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);

INSERT INTO dealerships (name, address, phone) VALUES
('Philly Luxury Motors', '500 Walnut St, Philadelphia, PA', '215-111-2222'),
('Elite Auto Gallery', '900 Chestnut St, Philadelphia, PA', '215-333-4444');

INSERT INTO vehicles (VIN, make, model, vehicleType, price, sold) VALUES
('LX001', 'BMW', 'X5', 'SUV', 65000, 0),
('LX002', 'Mercedes-Benz', 'C300', 'Sedan', 48000, 1),
('LX003', 'Audi', 'A6', 'Sedan', 55000, 0),
('LX004', 'Lexus', 'RX350', 'SUV', 52000, 1),
('LX005', 'Porsche', 'Cayenne', 'SUV', 85000, 0);

INSERT INTO inventory (dealership_id, VIN) VALUES
(1, 'LX001'),
(1, 'LX002'),
(1, 'LX003'),
(2, 'LX004'),
(2, 'LX005');

INSERT INTO sales_contracts (VIN, sale_date, price) VALUES
('LX002', '2024-03-21', 47000),
('LX004', '2024-04-10', 51000);

SELECT 
    v.VIN,
    v.make,
    v.model,
    v.price,
    d.name AS dealership_name
FROM vehicles v
LEFT JOIN inventory i ON v.VIN = i.VIN
LEFT JOIN dealerships d ON i.dealership_id = d.dealership_id
ORDER BY d.name, v.make, v.model;

SELECT 
    v.VIN,
    v.make,
    v.model,
    v.price,
    d.name AS dealership_name
FROM vehicles v
JOIN inventory i ON v.VIN = i.VIN
JOIN dealerships d ON i.dealership_id = d.dealership_id
WHERE v.price > 50000
ORDER BY v.price DESC;

SELECT 
    v.VIN,
    v.make,
    v.model,
    v.price,
    d.name AS dealership_name,
    sc.sale_date,
    sc.price AS sold_price
FROM vehicles v
LEFT JOIN inventory i ON v.VIN = i.VIN
LEFT JOIN dealerships d ON i.dealership_id = d.dealership_id
LEFT JOIN sales_contracts sc ON v.VIN = sc.VIN
ORDER BY v.model;

SELECT 
    make,
    model,
    vehicleType,
    price
FROM vehicles
WHERE price = (SELECT MAX(price) FROM vehicles);

SELECT 
    sc.contract_id,
    sc.sale_date,
    sc.price AS sold_price,
    v.make,
    v.model,
    d.name AS dealership_name,
    d.address
FROM sales_contracts sc
JOIN vehicles v ON sc.VIN = v.VIN
JOIN inventory i ON v.VIN = i.VIN
JOIN dealerships d ON i.dealership_id = d.dealership_id
WHERE d.address LIKE '%Philadelphia%';

SELECT 
    sc.contract_id,
    sc.sale_date,
    sc.price AS sold_price,
    v.make,
    v.model,
    d.name AS dealership_name,
    d.address
FROM sales_contracts sc
JOIN vehicles v ON sc.VIN = v.VIN
JOIN inventory i ON v.VIN = i.VIN
JOIN dealerships d ON i.dealership_id = d.dealership_id
WHERE v.model = 'C300';
