-- Extension Languages (PL/pgSQL) · Problem task — Aviation — Task 4: Converting DD to DMS
-- (run ../setup.sql first)

-- One coordinate: DD -> DMS, e.g. 0.0001 -> 0° 00' 0.36''
DROP FUNCTION IF EXISTS aviation.dd_to_dms(double precision);

CREATE OR REPLACE FUNCTION aviation.dd_to_dms(dd double precision)
    RETURNS text
    LANGUAGE 'plpgsql'
    IMMUTABLE PARALLEL SAFE
    RETURNS NULL ON NULL INPUT
AS $BODY$
DECLARE
    -- first everything in seconds rounded to 0.01, so that e.g. 59' 60.00'' never appears
    total_seconds numeric := round(abs(dd::numeric) * 3600, 2);
    degrees_part integer;
    minutes_part integer;
    seconds_part numeric;
BEGIN
    degrees_part := floor(total_seconds / 3600);
    minutes_part := floor((total_seconds - degrees_part * 3600) / 60);
    seconds_part := total_seconds - degrees_part * 3600 - minutes_part * 60;

    RETURN CASE WHEN dd < 0 THEN '-' ELSE '' END
        || degrees_part || '° '
        || lpad(minutes_part::text, 2, '0') || ''' '
        || to_char(seconds_part, 'FM90.00') || '''''';
END;
$BODY$;

-- The whole location point(latitude, longitude) -> e.g. 50° 04' 16.82'' N, 19° 47' 59.64'' E
DROP FUNCTION IF EXISTS aviation.dd_to_dms(point);

CREATE OR REPLACE FUNCTION aviation.dd_to_dms(location point)
    RETURNS text
    LANGUAGE 'sql'
    IMMUTABLE PARALLEL SAFE
    RETURNS NULL ON NULL INPUT
AS $BODY$
    -- the sign replaced by the hemisphere letter: N/S for latitude, E/W for longitude
    SELECT aviation.dd_to_dms(abs(location[0])) || CASE WHEN location[0] < 0 THEN ' S' ELSE ' N' END
        || ', '
        || aviation.dd_to_dms(abs(location[1])) || CASE WHEN location[1] < 0 THEN ' W' ELSE ' E' END;
$BODY$;

-- Tests
SELECT aviation.dd_to_dms(0.0001);                            -- 0° 00' 0.36''
SELECT aviation.dd_to_dms(50.071338);                         -- 50° 04' 16.82''
SELECT aviation.dd_to_dms(point(50.071338, 19.799900));       -- 50° 04' 16.82'' N, 19° 47' 59.64'' E
SELECT city_name, location, aviation.dd_to_dms(location) AS location_dms
FROM aviation.city;
