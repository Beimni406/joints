USE luxury_dealership;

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
