-- Extension Languages (PL/pgSQL) · Problem task — Aviation — Task 6: The two most distant locations
-- (run ../setup.sql and ../task_01_b/solution.sql first — uses aviation.haversine_sql)

-- A "table" as an argument: an array of rows of a composite type (location_id, location)
DROP FUNCTION IF EXISTS aviation.most_distant(aviation.location_item[]);
DROP TYPE IF EXISTS aviation.location_item;

CREATE TYPE aviation.location_item AS (
    location_id integer,   -- city or airport ID
    location point         -- (latitude, longitude) in DD
);

CREATE OR REPLACE FUNCTION aviation.most_distant(locations aviation.location_item[])
    RETURNS TABLE (location_id_1 integer, location_id_2 integer, distance_km double precision)
    LANGUAGE 'sql'
    STABLE PARALLEL SAFE
AS $BODY$
    -- each pair only once (a < b), from the largest distance; WITH TIES also returns ties
    SELECT a.location_id, b.location_id, aviation.haversine_sql(a.location, b.location)
    FROM unnest(locations) a CROSS JOIN unnest(locations) b
    WHERE a.location_id < b.location_id
    ORDER BY 3 DESC
    FETCH FIRST 1 ROWS WITH TIES;
$BODY$;

-- Test on the airports from the test queries: MXP (3) and RZE (5) are the farthest apart: 1107.32 km
SELECT * FROM aviation.most_distant(ARRAY[
    ROW(1, point(50.071338, 19.799900))::aviation.location_item,   -- KRK
    ROW(2, point(48.110298, 16.569700))::aviation.location_item,   -- VIE
    ROW(3, point(45.630600, 8.7281100))::aviation.location_item,   -- MXP
    ROW(4, point(45.673901, 9.7041700))::aviation.location_item,   -- BGY
    ROW(5, point(50.110000, 22.018999))::aviation.location_item    -- RZE
]);

-- All cities from the database (aviation.city has a city_id column)
SELECT * FROM aviation.most_distant(
    ARRAY(SELECT ROW(c.city_id, c.location)::aviation.location_item FROM aviation.city c)
);
