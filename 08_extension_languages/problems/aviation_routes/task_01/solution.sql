-- Extension Languages (PL/pgSQL) · Problem task — Aviation (functions working on database data) — Task 1: Airports within a radius of a city
-- (run ../setup.sql and ../../aviation/task_01_a/solution.sql first — needs aviation.haversine)

-- The first argument is the city name (text), as in the call from the task: find_nearest_airport('Tarnów', 100).
DROP FUNCTION IF EXISTS aviation.find_nearest_airport(point, integer);   -- the draft version (point, integer)
DROP FUNCTION IF EXISTS aviation.find_nearest_airport(text, integer);

CREATE OR REPLACE FUNCTION aviation.find_nearest_airport(city_name text, radius integer)
    RETURNS TABLE (
        airport text,
        distance double precision
    )
    LANGUAGE 'plpgsql'
    COST 100
    STABLE              -- reads tables, so not IMMUTABLE
    STRICT              -- NULL argument -> the function does not run
    PARALLEL SAFE
AS $$
DECLARE
    city_location point;        -- city location
    city_country  char(3);      -- city country
    multiplier    integer := 1; -- radius multiplier: 1, 2, 4, 8, ...
BEGIN
    IF radius <= 0 THEN
        RAISE EXCEPTION 'Radius must be > 0 (given %)', radius;
    END IF;

    -- $1 instead of city_name, so the parameter is not confused with the column c.city_name
    SELECT c.location, c.country_code
    INTO city_location, city_country
    FROM aviation.city c
    WHERE c.city_name = $1;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'There is no city % in aviation.city', $1;
    END IF;

    -- without airports the loop would never end
    IF NOT EXISTS (SELECT 1 FROM aviation.airport) THEN
        RETURN;
    END IF;

    LOOP
        -- 1) the same country as the city
        RETURN QUERY
            SELECT a.iata_airport_code::text, aviation.haversine(city_location, a.location)
            FROM aviation.airport a
            WHERE a.country_code = city_country
              AND aviation.haversine(city_location, a.location) <= radius * multiplier
            ORDER BY 2;   -- ORDER BY 2, because "distance" is also the name of an output variable
        IF FOUND THEN     -- RETURN QUERY sets FOUND when it returned at least one row
            RETURN;
        END IF;

        -- 2) any country
        RETURN QUERY
            SELECT a.iata_airport_code::text, aviation.haversine(city_location, a.location)
            FROM aviation.airport a
            WHERE aviation.haversine(city_location, a.location) <= radius * multiplier
            ORDER BY 2;
        IF FOUND THEN
            RETURN;
        END IF;

        multiplier := multiplier * 2;
        RAISE INFO 'No airports found, increasing the radius to % km', radius * multiplier;
    END LOOP;
END;
$$;

COMMENT ON FUNCTION aviation.find_nearest_airport(text, integer) IS 'Argument radius should be given in km.';

-- Tests (distances from Tarnów: RZE 74.55, KRK 84.95, KTW 144.94, BTS 342.62 km)

-- 100 km, Poland: straight away RZE 74.55, KRK 84.95
SELECT * FROM aviation.find_nearest_airport('Tarnów', 100);

-- 50 km: nothing in Poland, nothing anywhere -> radius x2 = 100 km -> RZE, KRK
SELECT * FROM aviation.find_nearest_airport('Tarnów', 50);

-- 20 km: nothing at 20, 40 -> x4 = 80 km -> only RZE 74.55
SELECT * FROM aviation.find_nearest_airport('Tarnów', 20);

-- STRICT: NULL, the function does not run
SELECT * FROM aviation.find_nearest_airport(NULL, 100);

-- No such city: error. Run it only on its own! When running the whole file
-- the error would roll back the whole script, including CREATE FUNCTION.
-- SELECT * FROM aviation.find_nearest_airport('Gotham', 100);
