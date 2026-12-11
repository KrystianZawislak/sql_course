-- Extension Languages (PL/pgSQL) · T2/B — Years when May 1st is a Wednesday

CREATE SCHEMA IF NOT EXISTS functions;

CREATE OR REPLACE FUNCTION functions.may_1st_wednesdays(number_of_years INTEGER) RETURNS SETOF DATE AS $$
DECLARE
    current_year INTEGER := EXTRACT(YEAR FROM current_date);
    day_date DATE;
BEGIN
    IF number_of_years < 1 THEN
        RAISE NOTICE 'The number of years must be positive!';
        RETURN;
    END IF;

    -- years searched: current, current + 1, ..., current + number_of_years - 1
    FOR i IN 0..number_of_years - 1 LOOP
        day_date := make_date(current_year + i, 5, 1);
        IF EXTRACT(ISODOW FROM day_date) = 3 THEN   -- 3 = Wednesday
            RETURN NEXT day_date;
        END IF;
    END LOOP;
    RETURN;
END;
$$ LANGUAGE 'plpgsql';

-- Test (current year 2026): 20 years -> 2030-05-01, 2041-05-01
SELECT * FROM functions.may_1st_wednesdays(20);
