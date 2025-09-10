-- Encuentra la cantidad de viajes para cada empresa de taxis cuyo nombre contenga las palabras 
-- "Yellow" o "Blue" del 1 al 7 de noviembre de 2017. Nombra la variable resultante trips_amount. 
-- Agrupa los resultados por el campo company_name.

SELECT
    cabs.company_name AS company_name,
    COUNT(trips.trip_id) AS trips_amount
FROM
    trips
    LEFT JOIN cabs ON cabs.cab_id = trips.cab_id 
WHERE
    trips.start_ts::date BETWEEN '2017-11-15' AND '2017-11-16'
GROUP BY
    cabs.company_name;
