USE luxury_dealership;

SELECT 
    make,
    model,
    vehicleType,
    price
FROM vehicles
WHERE price = (SELECT MAX(price) FROM vehicles);
