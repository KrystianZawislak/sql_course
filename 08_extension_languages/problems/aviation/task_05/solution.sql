-- Extension Languages (PL/pgSQL) · Problem task — Aviation — Task 5: Converting DMS to DD
-- (run ../setup.sql first)

-- One coordinate: DMS -> DD, e.g. 0° 00' 0.36'' -> 0.0001
-- Sign: a leading minus or the S/W hemisphere at the end gives a negative value.
DROP FUNCTION IF EXISTS aviation.dms_to_dd(text);

CREATE OR REPLACE FUNCTION aviation.dms_to_dd(dms text)
    RETURNS double precision
    LANGUAGE 'plpgsql'
    IMMUTABLE PARALLEL SAFE
    RETURNS NULL ON NULL INPUT
AS $BODY$
DECLARE
    -- three numbers taken from the text: degrees, minutes, seconds
    numbers text[] := ARRAY(SELECT m[1] FROM regexp_matches(dms, '[0-9]+(?:\.[0-9]+)?', 'g') AS m);
    dd numeric;
BEGIN
    IF array_length(numbers, 1) IS DISTINCT FROM 3 THEN
        RAISE NOTICE 'Invalid DMS format: %', dms;
        RETURN NULL;
    END IF;

    dd := numbers[1]::numeric + numbers[2]::numeric / 60 + numbers[3]::numeric / 3600;

    IF trim(dms) LIKE '-%' OR upper(dms) ~ '[SW]\s*$' THEN
        dd := -dd;
    END IF;

    RETURN round(dd, 6);   -- 6 decimal places, like the coordinates in the database
END;
$BODY$;

-- The whole location: two DMS coordinates -> point(latitude, longitude)
DROP FUNCTION IF EXISTS aviation.dms_to_dd(text, text);

CREATE OR REPLACE FUNCTION aviation.dms_to_dd(latitude_dms text, longitude_dms text)
    RETURNS point
    LANGUAGE 'sql'
    IMMUTABLE PARALLEL SAFE
    RETURNS NULL ON NULL INPUT
AS $BODY$
    SELECT point(aviation.dms_to_dd(latitude_dms), aviation.dms_to_dd(longitude_dms));
$BODY$;

-- Tests
SELECT aviation.dms_to_dd('0° 00'' 0.36''''');                         -- 0.0001
SELECT aviation.dms_to_dd('50° 04'' 16.82'''' N');                     -- 50.071339
SELECT aviation.dms_to_dd('0° 30'' 0.00'''' S');                       -- -0.5
SELECT aviation.dms_to_dd('50° 04'' 16.82'''' N', '19° 47'' 59.64'''' E');   -- (50.071339,19.7999)
-- Round trip (difference up to 0.000003 because DMS seconds are rounded to 0.01)
SELECT aviation.dms_to_dd(aviation.dd_to_dms(50.071338));
