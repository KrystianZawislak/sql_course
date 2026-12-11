-- Extension Languages (PL/pgSQL) · Problem task — Aviation — Task 1.B: Haversine distance in plain SQL
-- (run ../setup.sql first)

DROP FUNCTION IF EXISTS aviation.haversine_sql(point, point);

CREATE OR REPLACE FUNCTION aviation.haversine_sql(p point, q point)
    RETURNS double precision
    LANGUAGE 'sql'
    COST 1
    IMMUTABLE PARALLEL SAFE
    RETURNS NULL ON NULL INPUT   -- when any argument is NULL, the function does not run and returns NULL
AS $BODY$
    -- the whole formula in one SELECT (an SQL function has no variables)
    SELECT round((2 * 6371.008 * asin(sqrt(
        ((1 - cos(radians(q[0] - p[0])))
         + cos(radians(p[0])) * cos(radians(q[0])) * (1 - cos(radians(q[1] - p[1])))) / 2
    )))::numeric, 2)::double precision;
$BODY$;

COMMENT ON FUNCTION aviation.haversine_sql(point, point) IS 'Coordinates of each point are given in the format (latitude, longitude).';

-- Test: Kraków (KRK) -> Milano (MXP), expected 961.05 km
SELECT aviation.haversine_sql(point(50.071338, 19.799900), point(45.630600, 8.7281100));
