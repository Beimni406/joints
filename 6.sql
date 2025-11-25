USE luxury_dealership;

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
