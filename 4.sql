USE luxury_dealership;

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
