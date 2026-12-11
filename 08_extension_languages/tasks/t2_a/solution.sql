-- Extension Languages (PL/pgSQL) · T2/A — Friday the 13th in a given year

CREATE SCHEMA IF NOT EXISTS functions;

CREATE OR REPLACE FUNCTION functions.fridays_13th(year_value INTEGER) RETURNS SETOF DATE AS $$
DECLARE
    day_date DATE;
BEGIN
    FOR month_no IN 1..12 LOOP
        day_date := make_date(year_value, month_no, 13);
        -- ISODOW: 1 = Monday ... 5 = Friday ... 7 = Sunday
        IF EXTRACT(ISODOW FROM day_date) = 5 THEN
            RETURN NEXT day_date;
        END IF;
    END LOOP;
    RETURN;
END;
$$ LANGUAGE 'plpgsql';

-- Test: 2099 -> 2099-02-13, 2099-03-13, 2099-11-13
SELECT * FROM functions.fridays_13th(2099);
