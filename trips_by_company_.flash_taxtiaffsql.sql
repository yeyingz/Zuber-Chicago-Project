-- 3.

-- Del 1 al 7 de noviembre de 2017, las empresas de taxis más populares fueron 
-- Flash Cab y Taxi Affiliation Services. Encuentra el número de viajes de estas dos empresas 
-- y asigna a la variable resultante el nombre trips_amount. 
-- Junta los viajes de todas las demás empresas en el grupo "Other". 
-- Agrupa los datos por nombres de empresas de taxis. 
-- Asigna el nombre company al campo con nombres de empresas de taxis. 
-- Ordena el resultado en orden descendente por trips_amount.


SELECT
    CASE 
        WHEN cabs.company_name = 'Flash Cab' THEN 'Flash Cab'
        WHEN cabs.company_name = 'Taxi Affiliation Services' THEN 'Taxi Affiliation Services'
        ELSE 'Other'
    END AS company,
    COUNT(trips.trip_id) AS trips_amount
FROM
    trips
    INNER JOIN cabs ON cabs.cab_id = trips.cab_id 
WHERE
    trips.start_ts::date BETWEEN '2017-11-01' AND '2017-11-07'
GROUP BY
    company
ORDER BY 
    trips_amount DESC;