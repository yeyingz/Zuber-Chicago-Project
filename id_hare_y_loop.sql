-- 4.
-- Recuperar los identificadores de los barrios de O'Hare y Loop de la tabla neighborhoods.
-- El resultado debe contener los siguientes campos: neighborhood_id y name.
-- El nombre de los barrios debe contener la palabra 'Hare' o ser igual a 'Loop'.
-- El resultado debe estar ordenado por neighborhood_id de forma ascendente.

SELECT 
    neighborhood_id,
    name
FROM
    neighborhoods
WHERE
    name LIKE '%Hare' OR name LIKE 'Loop'