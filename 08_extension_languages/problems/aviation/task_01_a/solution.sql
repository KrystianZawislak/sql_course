-- Extension Languages (PL/pgSQL) · Problem task — Aviation — Task 1.A: Haversine distance in PL/pgSQL
-- (run ../setup.sql first)

DROP FUNCTION IF EXISTS aviation.haversine(point, point);

CREATE OR REPLACE FUNCTION aviation.haversine(p point, q point)
    RETURNS double precision
    LANGUAGE 'plpgsql'
    COST 100
    IMMUTABLE PARALLEL SAFE
    RETURNS NULL ON NULL INPUT   -- when any argument is NULL, the function does not run and returns NULL
AS $BODY$
DECLARE
    r CONSTANT double precision := 6371.008;         -- Earth's radius in km
    lat1 double precision := radians(p[0]);          -- latitude of p
    lat2 double precision := radians(q[0]);          -- latitude of q
    dlat double precision := radians(q[0] - p[0]);   -- latitude difference
    dlon double precision := radians(q[1] - p[1]);   -- longitude difference
    a double precision;
BEGIN
    RAISE INFO 'haversine: start, p = %, q = %', p, q;   -- message that the function has started (Messages tab)
    -- hav(x) = (1 - cos x) / 2
    a := ((1 - cos(dlat)) + cos(lat1) * cos(lat2) * (1 - cos(dlon))) / 2;
    RETURN round((2 * r * asin(sqrt(a)))::numeric, 2);
END;
$BODY$;

COMMENT ON FUNCTION aviation.haversine(point, point) IS 'Coordinates of each point are given in the format (latitude, longitude);';

-- Test: Kraków (KRK) -> Milano (MXP), expected 961.05 km
SELECT aviation.haversine(point(50.071338, 19.799900), point(45.630600, 8.7281100));

-- Test of RETURNS NULL ON NULL INPUT: result NULL and no INFO message in Messages (the function does not run)
SELECT aviation.haversine(NULL, point(45.630600, 8.7281100));
SELECT aviation.haversine(point(50.071338, NULL), point(45.630600, 8.7281100));
