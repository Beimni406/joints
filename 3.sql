USE luxury_dealership;

SELECT 
    v.VIN,
    v.make,
    v.model,
    v.price,
    d.name AS dealership_name
FROM vehicles v
JOIN inventory i ON v.VIN = i.VIN
JOIN dealerships d ON i.dealership_id = d.dealership_id
WHERE v.price > 75
ORDER BY v.price DESC;
