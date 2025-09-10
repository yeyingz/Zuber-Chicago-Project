-- 6.

-- Recupera de la tabla de trips todos los viajes que comenzaron en el Loop (pickup_location_id: 50) 
-- el sábado y terminaron en O'Hare (dropoff_location_id: 63). 
-- Obtén las condiciones climáticas para cada viaje. 
-- Utiliza el método que aplicaste en la tarea anterior. 
-- Recupera también la duración de cada viaje.
-- Ignora los viajes para los que no hay datos disponibles sobre las condiciones climáticas.

-- Las columnas de la tabla deben estar en el siguiente orden:

-- start_ts
-- weather_conditions
-- duration_seconds
-- Ordena por trip_id.

SELECT
    start_ts,
    climate.weather_conditions,
    duration_seconds
FROM
    trips
INNER JOIN (
    SELECT 
        ts,
        CASE
            WHEN description LIKE '%rain%' OR description LIKE '%storm%' THEN 'Bad'
            ELSE 'Good'
        END AS weather_conditions
    FROM
        weather_records
    ) climate ON climate.ts = trips.start_ts 
WHERE 
    trips.pickup_location_id = 50 
    AND trips.dropoff_location_id = 63
    AND EXTRACT(DOW FROM trips.start_ts) = 6
ORDER BY
    trip_id
    